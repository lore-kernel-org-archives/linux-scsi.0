Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289494;
	b=o+dTmtt8lHq78qNSJ0xhdY3LLe67mNU6nIGxxzDSb+bNmln7tqTValsOG1Finf/YojAw
	 J7yefq0to48IM0RpiEcBN5HvdWBbpBDj8CtPEkXM6Kkcclm1mQfd3n+uHVE+6kNI6zL28
	 Wwz4pFTb5aOCGDnu/PBTXU6kRcF1Pj4/6YY+keD8TE7C6n6Qhni5hhRrboT6EaxlqV5YU
	 vCLRyL/wOLKosYjX2xbOfIUEnfaG7fwgrmimTVwBGwyiOyxrRbmNtth9Qp7VDRZx3243i
	 SbAyve79tohAKAlMZ3oUjoUQagjfbuxemSQ5rM9jUebryFMTddfs22EcmnCdlr+0y5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=N1hQr+lTEQpBJPZD2aL2E9klO/Z5e+r10SBIZsvD63E=;
	b=4titVbIUbxVP1C7+Rs0N7/ALaWvsDoe+z+0LhH4nyE7zeJcHotBlnKhmLqNgo08SzHO7
	 ObxwAkVy1Tce8itRTBlwrcxTcCfmXDiEULkpuzHqD+KTKKyR5/a0QULtoD9FJW1mjlEKi
	 7dit+hijMeciSQOD6VFjJcaUU3KT5CsTkVHNhEHnjqzQvjDSjcby4t4UbBsuCliau9p8Z
	 MEYXvePk7c1rc2hDLJ31/dJ+JU1GDhJWNpGtZ1ZJPjmPHj1Um+tJ8Mlzz0dNyHwer6pZO
	 td1C/PS8Js12/NvFeNwwebJocYaOq77YtobbTSdW0uTwgjqMiyNKlQadRK0gmMKqL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Zwtdo42V;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9291606A684
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9291606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Zwtdo42V
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jUtX179789;
	Thu, 3 Dec 2026 01:17:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=N1hQr+lTEQpBJPZD2aL2E9k
	lO/Z5e+r10SBIZsvD63E=; b=Zwtdo42VJi0pavt/TDXK9RG8CgY836FP8i6Q+s3
	NCZdLj3OV3jaedIsQsuGVtyHxAq9YYHu9eYpnNRKfWBmC6AU5F1PcW6XQjQUL7Nl
	A5wRTKYeG2w5fsN5q7tluRoClJ+kjn8xVS+KUCPSpUx++hBPnmtfTld/W1Rq7iOk
	jch0M0LFdNDJr+3ACXJrD32rojiu3SGmneG+dQOkvXHachV52jyyVRPDRNpWZ6za
	HCFk8p0KWTXKtu7td3Qj+6Yx+8Nf/KEd1GdZuxAMIOXkZjMQZBd9q9eXMXNyTXhZ
	hBJDqpmXikyglO0iFohZy4eJ4LM+5L6GrmBzoxIzJij8rDQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jaquxbmt4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:17:56 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 3 Dec 2026 01:17:56 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 3 Dec 2026 01:17:56 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id EDFDB3F7084;
	Thu,  3 Dec 2026 01:17:53 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH] scsi: qla2xxx: Take the port from ISP control/status
Date: Thu, 3 Dec 2026 14:47:40 +0530
Message-ID: <20261203091740.6044-1-njavali@marvell.com>
X-Mailer: git-send-email 2.23.1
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
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX33CJtsFiBkqM
 KyYn3mSjru4CWodcKWubmVP3JW0jAZVYLk4Mpx2K66M1Ut0pSm8QeA2DSttAvlKZ98UGrOLKW/g
 xbimAKHAljHrG3HadGmtcjr/5lzdzGU=
X-Proofpoint-ORIG-GUID: AnH-ulDkzjGNxdqLpSmCoDkKc8vcqC7b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX5ljNTnsO8WNG
 rHEdb1X7fUgXpao38uXG26TF3tpeLDk6AJYwMESf2UBP3q5EJq2ZwYhuce1MFR2/arlK413wGAe
 0c7BRINfRvJEZEh7zhz07KzhMkQSGwtHcvfK871te4jlVVrcVJSTvgV0gq6HxXBuEPMUt5VciI0
 nUOlPU67k2RG5fesA3alMxqAUSs56OiRcAIauBt8hyzQXhwUe9gAukkVOiKOBsOAGrNiIEJcw5O
 9TlPUZjao8JBszSJLdtJILYwlKRfuWtWIvXLKhODPP50LysMBGNnVpPzNz9WNaxPAlJgucECks/
 l1b342Q6C00ExOHi9Gcx38+Z3jqQ8a9TpAhjL7FbdsBz5bbEvXv60yXlrbDB8Emdx56bPo0HUD+
 R4UvNxKxESze1iu7MT1mbxxi455VmNHk+a4HveZZXNf7WxTuTtpioTvrPFuQTqTbeXpGypDcWCT
 XL4GtF9A5S8vjKw5JyA==
X-Proofpoint-GUID: AnH-ulDkzjGNxdqLpSmCoDkKc8vcqC7b
X-Authority-Analysis: v=2.4 cv=dYIVTnXe c=1 sm=1 tr=0 ts=6b1133c4 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=VwQbUJbxAAAA:8 a=M5GUcnROAAAA:8
 a=uNE-x4zTuO_hIwuPCvgA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01

Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and presents every function
as function 0, so every port selects port 0 NVRAM and the same WWPN.
A wider PCI config read of the pin is not usable: pci-hyperv clears
that byte at any access width.

Read the port from the passed-through control/status register. On
27xx/28xx/29xx bits 15:12 are the physical port 0-3. On 25xx the port
is bit 15. Replace port_no from ctrl_status only when the INTx pin and
PCI function are both zero; bare metal keeps the value from
PCI_INTERRUPT_PIN when the pin is valid. Other FWI2 adapters use bit 15
under the same condition and store that value in portnum. 27xx/28xx/29xx
do not use portnum.

Cc: stable@vger.kernel.org
Fixes: 7268e509b43a ("scsi: qla2xxx: Handle INTx not connected while passing through")
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_fw.h |  5 ++-
 drivers/scsi/qla2xxx/qla_os.c | 72 +++++++++++++++++++++++++++++++++--
 2 files changed, 72 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_fw.h b/drivers/scsi/qla2xxx/qla_fw.h
index 98bc4a57b59b..400088e0a9e7 100644
--- a/drivers/scsi/qla2xxx/qla_fw.h
+++ b/drivers/scsi/qla2xxx/qla_fw.h
@@ -1173,7 +1173,10 @@ struct device_reg_24xx {
 #define CSRX_FLASH_ACCESS_ERROR	BIT_18	/* Flash/NVRAM Access Error. */
 #define CSRX_DMA_ACTIVE		BIT_17	/* DMA Active status. */
 #define CSRX_DMA_SHUTDOWN	BIT_16	/* DMA Shutdown control status. */
-#define CSRX_FUNCTION		BIT_15	/* Function number. */
+#define CSRX_FUNCTION		BIT_15	/* 24xx function 0 or 1. */
+/* Physical port 0-3 on 27xx/28xx/29xx. */
+#define CSRX_PORT_MASK		(BIT_15 | BIT_14 | BIT_13 | BIT_12)
+#define CSRX_PORT_SHIFT		12
 					/* PCI-X Bus Mode. */
 #define CSRX_PCIX_BUS_MODE_MASK	(BIT_11|BIT_10|BIT_9|BIT_8)
 #define PBM_PCI_33MHZ		(0 << 8)
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 71fdac896a59..78fe267238d6 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -2704,6 +2704,66 @@ static struct isp_operations qla29xx_isp_ops = {
 	.initialize_adapter	= qla2x00_initialize_adapter,
 };
 
+/*
+ * Physical port from the ISP control/status register.
+ *
+ * The register is in the MMIO block mapped by iospace_config (BAR0 on
+ * 27xx/28xx/29xx, BAR1 on 25xx). Hyper-V does not emulate it, so it
+ * still names the port when DDA presents every function as function 0
+ * and forces PCI_INTERRUPT_PIN to 0.
+ *
+ * 27xx/28xx/29xx use ctrl_status[15:12] for physical port 0-3 when the
+ * INTx pin and PCI function are both 0. 25xx uses bit 15 (function 0
+ * or 1) under the same condition; bits 14:12 are not a port number on
+ * that chip. Other FWI2 adapters use bit 15 under the same condition.
+ * Read this after
+ * iospace_config() and before qla24xx_reset_risc() writes
+ * ctrl_status. Do not decrement.
+ */
+static void
+qla2x00_port_no_from_csrx(struct qla_hw_data *ha)
+{
+	struct device_reg_24xx __iomem *reg;
+	u32 csr, port;
+	u8 pin = 0;
+
+	if (!IS_FWI2_CAPABLE(ha) || IS_P3P_TYPE(ha) || !ha->iobase)
+		return;
+
+	pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &pin);
+	if (pin || PCI_FUNC(ha->pdev->devfn))
+		return;
+
+	reg = &ha->iobase->isp24;
+	csr = rd_reg_dword(&reg->ctrl_status);
+
+	if (IS_QLA27XX(ha) || IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
+		port = (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
+		if (port > 3) {
+			ql_log_pci(ql_log_warn, ha->pdev, 0x00e2,
+			    "port %u from ctrl_status=0x%x is out of range.\n",
+			    port, csr);
+			return;
+		}
+		ha->port_no = port;
+		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
+		    "port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    port, csr);
+		return;
+	}
+
+	ha->port_no = (csr & CSRX_FUNCTION) ? 1 : 0;
+	ha->portnum = ha->port_no;
+	if (IS_QLA25XX(ha))
+		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
+		    "25xx port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    ha->port_no, csr);
+	else
+		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
+		    "pin and function are 0; ctrl_status=0x%x port=%u.\n",
+		    csr, ha->port_no);
+}
+
 static inline void
 qla2x00_set_isp_flags(struct qla_hw_data *ha)
 {
@@ -2889,7 +2949,12 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
 		/* Get adapter physical port no from interrupt pin register. */
 		pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &ha->port_no);
 		if (ha->port_no == 0) {
-			/* None of INT[A|B|C|D] may be virtualized by vfio */
+			/*
+			 * vfio and Hyper-V DDA clear or force the pin to 0;
+			 * PCI_FUNC() is not the physical port on quad adapters.
+			 * 25xx/27xx/28xx/29xx replace port_no from
+			 * ctrl_status when pin and function are both 0.
+			 */
 			ha->port_no = PCI_FUNC(ha->pdev->devfn);
 		} else if (IS_QLA25XX(ha) || IS_QLA2031(ha) || IS_QLA27XX(ha) ||
 			   IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
@@ -3256,7 +3321,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->mr.host_info_resend = false;
 		ha->mr.hinfo_resend_timer_tick = QLAFX00_HINFO_RESEND_INTERVAL;
 	} else if (IS_QLA27XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3273,7 +3337,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->nvram_conf_off = ~0;
 		ha->nvram_data_off = ~0;
 	} else if (IS_QLA28XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3290,7 +3353,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->nvram_conf_off = ~0;
 		ha->nvram_data_off = ~0;
 	} else if (IS_QLA29XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3327,6 +3389,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		goto iospace_config_failed;
 
+	qla2x00_port_no_from_csrx(ha);
+
 	ql_log_pci(ql_log_info, pdev, 0x001d,
 	    "Found an ISP%04X irq %d iobase 0x%p.\n",
 	    pdev->device, pdev->irq, ha->iobase);
-- 
2.52.0

