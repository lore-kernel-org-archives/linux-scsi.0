Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849927;
	b=Bt9wt5kqW0yEF8KsrtfmdgLjuOd4Fxy/0OCoZKJpS1c//YdKDM8DWEMVR3pHst0lPEyt
	 p/ErXq3h9O3Iq+ZGWLdefBGCJ2pS4bA99G2BV4h9eAXiZkpyqTzek7psbayyzGQ+DCxMt
	 euGX+sTTLIl1h88alqmMwarj6VBw/y0USq+9BBvr4YrDNS7p6otvb7TBOBy4kINFZmS9v
	 D/2ucAQxPJZeUeDs+z0UcwxzXy1v+ARXmGC7mAz7kytTkwHD1oMKYlK6yaf1iQ9eocxcq
	 bw53XuuugMWPb3yn85+iGfOJlEhcrA1MVGfqjOhgvM8aLoT3U8RZRs78EuujsykoWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849927;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=pAp4vZWu0xrDEheUBnhxWtr3yJDfePix9dhjNrC2kv0=;
	b=5iDob95b2uDGayFX3zDR7ji7QsQ0Fi7yXpC61Wz7DRHxoiQ/i9NcwiIICKn+tSm2vtQY
	 NK2O/GCG8mKK58Oiayr4nQkOhDRP+4eLqkv8MCN7SOmMzGcNbsdtsx9VRpnP7Y+KG+Bxx
	 wa63QonqWoPn5gxrIDoZBwlSLuIIEx+VHBpr0iJoxYO5GavKSb4Zu6hGFI2XtuAPOBLZP
	 d+p5rl4Zg4B2og/9xOONL6oDGGrb4nD3r+LbLmQQJIUcARmnA/t53oNzjlJSnsJA6in0z
	 BJnlZO0tRrNsUrjGQiSpkEaLe2665Bx6pwM0tagkOsoDDejT4QaH1lNJR/sCky9vfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hunter.camera;
	spf=pass smtp.mailfrom=hunter.camera;
	dkim=pass header.d=hunter.camera header.i=@hunter.camera header.a=rsa-sha256 header.s=key1 header.b=dr3iFbQp;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B642606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 20:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hunter.camera
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hunter.camera
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hunter.camera header.i=@hunter.camera header.a=rsa-sha256 header.s=key1 header.b=dr3iFbQp
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0jQh6SuGhS+mp2pBoUl6+lQi2r0kvZ8HWOza02wGxh4=;
 c=simple/simple; d=hunter.camera;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796849922; v=1; x=1797454722;
 b=dr3iFbQpfRQdC32s6/Uhu815Y5eQcBiUVUpsqeEB3KeY/RO0Zv7nrBMGEI2JtiwPGS9u1yed
 fIDh3DzbW+zOviCJbp1bZMR/IZc7sqikbzAQrOjTJxVCkJ35ChL1Nu45h3XRS16eoR4oMRYWBy5
 Vdy8/xaefXBbxc7haeys9uoA=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 21d34525a7778ed5;
	Wed, 09 Dec 2026 20:58:42 +0000
X-Mizu-Trace-ID: 21d34525a7778ed5
X-Migadu-Flow: FLOW_OUT
From: Andrew Hunter <andrew@hunter.camera>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-Id: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
Date: Wed, 9 Dec 2026 15:58:30 -0500
Cc: linux-usb@vger.kernel.org,
 linux-scsi@vger.kernel.org
To: Oliver Neukum <oneukum@suse.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Oliver,

The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
repeatedly in UAS mode during sustained reads. Roughly every 35-40
seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
timeout, and is recovered by a device reset. Transfers stall for ~30 s
each time.

For disclosure, debugging and preparing this report was assisted by =
Claude Opus 5.5.=20

Kernel: Linux davincibox 7.3.8-1.el9.elrepo.x86_64 #1 SMP =
PREEMPT_DYNAMIC Sun Dec 6 02:01:35 EST 2026 x86_64 x86_64 x86_64 =
GNU/Linux
Host controller:  01:00.0 USB controller [0c03]: Advanced Micro Devices, =
Inc. [AMD] X399 Series Chipset USB 3.1 xHCI Controller [1022:43ba] (rev =
02)]
Link: SuperSpeed Plus Gen 2x1 (10 Gbps), rear port, no hub

Tested:
- Reproduces with a Thunderbolt 4 cable and with a plain USB-C 10 Gbps
cable
- Reproduces with dd if=3D/dev/sdq of=3D/dev/null bs=3D4M =
status=3Dprogress
- Lowering max_sectors_kb to 128 or 64 did not help
- usb-storage.quirks=3D11b0:a019:u (IGNORE_UAS) fixes it:
no aborts or resets, steady 300-500 MB/s.

dmesg (UAS mode, USB-C cable):

[ 7755.892577] usb 2-2: new SuperSpeed Plus Gen 2x1 USB device number 10 =
using xhci_hcd
[ 7755.907622] usb 2-2: New USB device found, idVendor=3D11b0, =
idProduct=3Da019, bcdDevice=3D 1.00
[ 7755.913596] usb 2-2: New USB device strings: Mfr=3D2, Product=3D3, =
SerialNumber=3D1
[ 7755.913602] usb 2-2: Product: CFexpress PG05
[ 7755.913605] usb 2-2: Manufacturer: ProGrade
[ 7755.933218] scsi host11: uas
[ 7756.788536] scsi 11:0:0:0: Direct-Access ProGrade CFexpress PG05 0 =
PQ: 0 ANSI: 6
[ 7756.790971] sd 11:0:0:0: [sdq] 1000215216 512-byte logical blocks: =
(512 GB/477 GiB)
[ 7756.791210] sd 11:0:0:0: [sdq] Write cache: enabled, read cache: =
enabled, doesn't support DPO or FUA
[ 7756.815397] sd 11:0:0:0: [sdq] Optimal transfer size 33553920 bytes
[ 7799.682212] sd 11:0:0:0: [sdq] tag#16 uas_eh_abort_handler 0 uas-tag =
17 inflight: CMD IN
[ 7799.682223] sd 11:0:0:0: [sdq] tag#16 CDB: Read(10) 28 00 00 16 7e 28 =
00 04 00 00
[ 7799.694250] scsi host11: uas_eh_host_reset_handler start
[ 7799.813455] usb 2-2: reset SuperSpeed Plus Gen 2x1 USB device number =
10 using xhci_hcd
[ 7799.846667] scsi host11: uas_eh_host_reset_handler success
[ 7838.908732] sd 11:0:0:0: [sdq] tag#18 uas_eh_abort_handler 0 uas-tag =
11 inflight: CMD IN
[ 7838.908742] sd 11:0:0:0: [sdq] tag#18 CDB: Read(10) 28 00 00 ab 83 c8 =
00 04 00 00
[ 7838.919701] scsi host11: uas_eh_host_reset_handler start
[ 7839.038978] usb 2-2: reset SuperSpeed Plus Gen 2x1 USB device number =
10 using xhci_hcd
[ 7839.073143] scsi host11: uas_eh_host_reset_handler success

lsusb -v -d 11b0:a019:

Bus 002 Device 010: ID 11b0:a019 ATECH FLASH TECHNOLOGY CFexpress PG05
Negotiated speed: SuperSpeed+ (10Gbps)
Device Descriptor:
  bLength                18
  bDescriptorType         1
  bcdUSB               3.20
  bDeviceClass            0 [unknown]
  bDeviceSubClass         0 [unknown]
  bDeviceProtocol         0
  bMaxPacketSize0         9
  idVendor           0x11b0 ATECH FLASH TECHNOLOGY
  idProduct          0xa019 CFexpress PG05
  bcdDevice            1.00
  iManufacturer           2 ProGrade
  iProduct                3 CFexpress PG05
  iSerial                 1 [redacted]
  bNumConfigurations      1
  Configuration Descriptor:
    bLength                 9
    bDescriptorType         2
    wTotalLength       0x0079
    bNumInterfaces          1
    bConfigurationValue     1
    iConfiguration          0
    bmAttributes         0xc0
      Self Powered
    MaxPower                0mA
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        0
      bAlternateSetting       0
      bNumEndpoints           2
      bInterfaceClass         8 Mass Storage
      bInterfaceSubClass      6 SCSI
      bInterfaceProtocol     80 Bulk-Only
      iInterface              0
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x81  EP 1 IN
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst              15
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x02  EP 2 OUT
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst              15
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        0
      bAlternateSetting       1
      bNumEndpoints           4
      bInterfaceClass         8 Mass Storage
      bInterfaceSubClass      6 SCSI
      bInterfaceProtocol     98
      iInterface              0
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x81  EP 1 IN
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst              15
        MaxStreams             32
        Data-in pipe (0x03)
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x02  EP 2 OUT
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst              15
        MaxStreams             32
        Data-out pipe (0x04)
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x83  EP 3 IN
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst              15
        MaxStreams             32
        Status pipe (0x02)
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x04  EP 4 OUT
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0400  1x 1024 bytes
        bInterval               0
        bMaxBurst               0
        Command pipe (0x01)
Binary Object Store Descriptor:
  bLength                 5
  bDescriptorType        15
  wTotalLength       0x002a
  bNumDeviceCaps          3
  USB 2.0 Extension Device Capability:
    bLength                 7
    bDescriptorType        16
    bDevCapabilityType      2
    bmAttributes   0x0000f41e
      BESL Link Power Management (LPM) Supported
    BESL value     1024 us
    Deep BESL value    61440 us
  SuperSpeed USB Device Capability:
    bLength                10
    bDescriptorType        16
    bDevCapabilityType      3
    bmAttributes         0x00
    wSpeedsSupported   0x000e
      Device can operate at Full Speed (12Mbps)
      Device can operate at High Speed (480Mbps)
      Device can operate at SuperSpeed (5Gbps)
    bFunctionalitySupport   1
      Lowest fully-functional device speed is Full Speed (12Mbps)
    bU1DevExitLat          10 micro seconds
    bU2DevExitLat        2047 micro seconds
  SuperSpeedPlus USB Device Capability:
    bLength                20
    bDescriptorType        16
    bDevCapabilityType     10
    bmAttributes         0x00000001
      Sublink Speed Attribute count 2
      Sublink Speed ID count 1
    wFunctionalitySupport   0x1100
      Min functional Speed Attribute ID: 0
      Min functional RX lanes: 1
      Min functional TX lanes: 1
    bmSublinkSpeedAttr[0]   0x000a4030
      Speed Attribute ID: 0 10Gb/s Symmetric RX SuperSpeedPlus
    bmSublinkSpeedAttr[1]   0x000a40b0
      Speed Attribute ID: 0 10Gb/s Symmetric TX SuperSpeedPlus
Device Status:     0x0001
  Self Powered

Thanks,
Andrew Hunter=
