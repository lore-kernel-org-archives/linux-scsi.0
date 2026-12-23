Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996294;
	b=5Fbdaepp805t6nLcMzZD6FMqoFIjurTSgCXufBJpLVb0SGmntrlh+rCNHryCI6i/rUWH
	 CiShlSbNTl15QrXa6Tw2QguxEbGP77Gppe8R2+ZDrAzu3EPiSjKBVmtgG5yDHRkPu4e4t
	 4J84oQdUGOC4WMgaFw8I5G8HjJ6PA9u3tjCOBit9MI4xVRkJOXQzLT33RClMnykM70PJK
	 udylZ/RAQ1TRtVPv3HQWUH6KDEAe1CM4UecdhfnaCjMH9GcUfbAWATV+rflgR+M5w+r8f
	 Vp5vri1YstDkLwvL3dWM09262/v9T0t4sMGwRsx94NTzKWvlsql0kH73tlEzgwQNG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996294;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DXm9bA3jCfU8Pl2Rg2wpUyl+L6TRYwEU+ghBeUON3Qc=;
	b=18dojEeU/FN1MUa7tQWHuAEU8ExBUASjA+ta/hAZNacnP8NJvirF/kKJYclaU6/D786F
	 Vvw4yaaCghQFFFgKCSAl2ul1n0DOOLl/tKFuXdYMKNx1BHzmv15GFOg7FS1CzoPeHxFFG
	 weBGDbgNZmGwtsw4KLOVy55k5JFQ+QFGrrWbWho50FXQEa5LU3Wb+ztB1oVxsU8uz7lo0
	 UwjaOllK0tF1Qq+mjg4pUxk0rnk4bUfdjZ/7h2B057EFBnOhFlpoY9Z0WJ+HMRpKXSfrf
	 BL5Voz8R3fbpTShRHfPdi33j0PzSiFYgtFGR6nEgJAOp9wTSY3/hprOkEScXXiZTpcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D23606A31A;
	Wed, 23 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6589ebc6fe8011f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:fb1c214a-a310-4e93-ad9c-4c603bb8a090,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:6ea5bc9bf3533e57ae304db0c8c45be5,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6589ebc6fe8011f19a56ed5b684f684d-20261223
X-User: huxiaoying@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huxiaoying@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1916570872; Wed, 23 Dec 2026 11:24:43 +0800
From: Tom Hu <huxiaoying@kylinos.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Oliver Neukum <oneukum@suse.com>,
	linux-scsi@vger.kernel.org,
	Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH] usb: storage: Ignore UAS driver for SanDisk 3.2Gen1 storage device
Date: Wed, 23 Dec 2026 11:24:08 +0800
Message-Id: <20261223032408.919843-1-huxiaoying@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SanDisk 3.2Gen1 flash drive (0781:55a3) intermittently fails to
enumerate after a warm reboot when bound to the uas driver. When this
happens, the device behind the VL817 USB 3.0 hub (2-1.2) times out on
the xHCI Address Device command and is eventually left unenumerated:

  xhci_hcd 0000:04:00.3: Timeout while waiting for setup device command
  usb 2-1.2: device not accepting address 4, error -62
  usb 2-1.2: device not accepting address 5, error -71
  usb 2-1-port2: attempt power cycle
  usb 2-1.2: device not accepting address 6, error -71
  usb 2-1.2: device not accepting address 7, error -71
  usb 2-1-port2: unable to enumerate USB device

On restart the uas shutdown callback puts the device back into
usb-storage mode and calls usb_reset_device(). With UAS enabled the
device intermittently stops responding on the following boot. Forcing
the device to be handled by the usb-storage driver through
usb-storage.quirks=0781:55a3:u made 300 consecutive reboot cycles pass.

Add a US_FL_IGNORE_UAS quirk for this device so it falls back to
usb-storage automatically without requiring a kernel command line
parameter.

Reported-by: Tom Hu <huxiaoying@kylinos.cn>
Tested-by: Tom Hu <huxiaoying@kylinos.cn>
Signed-off-by: Tom Hu <huxiaoying@kylinos.cn>
Cc: stable@vger.kernel.org
---
 drivers/usb/storage/unusual_uas.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
index d6f86d5..5b9c014 100644
--- a/drivers/usb/storage/unusual_uas.h
+++ b/drivers/usb/storage/unusual_uas.h
@@ -52,6 +52,13 @@ UNUSUAL_DEV(0x059f, 0x1061, 0x0000, 0x9999,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_NO_REPORT_OPCODES | US_FL_NO_SAME),
 
+/* Reported-by: Tom Hu <huxiaoying@kylinos.cn> */
+UNUSUAL_DEV(0x0781, 0x55a3, 0x0000, 0x9999,
+		"SanDisk",
+		"3.2Gen1",
+		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+		US_FL_IGNORE_UAS),
+
 /* Reported-by: Zhihong Zhou <zhouzhihong@greatwall.com.cn> */
 UNUSUAL_DEV(0x0781, 0x55e8, 0x0000, 0x9999,
 		"SanDisk",
-- 
2.25.1

