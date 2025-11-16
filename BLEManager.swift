import CoreBluetooth

class BLEManager: NSObject, ObservableObject, CBCentralManagerDelegate, CBPeripheralDelegate {
    @Published var heartRate: Double = 0
    @Published var isConnected: Bool = false
    @Published var isScanning: Bool = false

    var centralManager: CBCentralManager!
    var peripheral: CBPeripheral?

    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            startScanning()
        } else {
            DispatchQueue.main.async {
                self.isConnected = false
                self.isScanning = false
            }
        }
    }

    func startScanning() {
        guard centralManager.state == .poweredOn, !isScanning else { return }
        centralManager.scanForPeripherals(withServices: [CBUUID(string: "180D")], options: nil)
        DispatchQueue.main.async {
            self.isScanning = true
        }
    }

    func stopScanning() {
        guard isScanning else { return }
        centralManager.stopScan()
        DispatchQueue.main.async {
            self.isScanning = false
        }
    }

    func disconnect() {
        if let peripheral = peripheral {
            centralManager.cancelPeripheralConnection(peripheral)
        }
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String : Any], rssi RSSI: NSNumber) {
        if peripheral.name?.lowercased().contains("whoop") ?? false {
            self.peripheral = peripheral
            stopScanning()  // Stop scanning once we found the device
            central.connect(peripheral, options: nil)
        }
    }

    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        DispatchQueue.main.async {
            self.isConnected = true
        }
        peripheral.delegate = self
        peripheral.discoverServices([CBUUID(string: "180D")])
    }

    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        DispatchQueue.main.async {
            self.isConnected = false
            self.heartRate = 0
        }
        self.peripheral = nil

        // Optionally restart scanning after disconnection
        if error != nil {
            print("Disconnected with error: \(error!.localizedDescription)")
            // Auto-reconnect after unexpected disconnection
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.startScanning()
            }
        }
    }

    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
        print("Failed to connect: \(error?.localizedDescription ?? "Unknown error")")
        self.peripheral = nil
        DispatchQueue.main.async {
            self.isConnected = false
        }
        // Retry scanning
        startScanning()
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        if let error = error {
            print("Error discovering services: \(error.localizedDescription)")
            return
        }
        guard let services = peripheral.services else { return }
        for service in services {
            peripheral.discoverCharacteristics([CBUUID(string: "2A37")], for: service)
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        if let error = error {
            print("Error discovering characteristics: \(error.localizedDescription)")
            return
        }
        guard let characteristics = service.characteristics else { return }
        for characteristic in characteristics {
            if characteristic.uuid == CBUUID(string: "2A37") {
                peripheral.setNotifyValue(true, for: characteristic)
            }
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        if let error = error {
            print("Error updating value: \(error.localizedDescription)")
            return
        }
        if let value = characteristic.value, value.count > 1 {
            let hr = Double(value[1])
            DispatchQueue.main.async {
                self.heartRate = hr
            }
        }
    }

    deinit {
        stopScanning()
        disconnect()
    }
}
