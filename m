Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939815;
	b=pSheUR9o9kSDDEVY/V7AZMcAfWlimZNMlFCqGboQTcenOa0tC4Ye5fdl1ze3JVvLN6ER
	 Yn1iUUyWKKiyhP6k6zqsNbqGTFC/7lNyVTf7rS8r1g2wBSavS/P8dftYIbS2Jo4zFnJ8P
	 uQmL+4C9pHWrH6w9TLEdJPDEnLURVTsXNimvJOgjg0NZtO0Muzp+iDt+UP7J8nWPzXP0M
	 IhYrDPusPK6US4Ms93Ca7kAWHbFiI1lZ0IC9jLCKOT/l0i8Glzjdp4Uai3F+VcVRQLRg7
	 NQcROI8xVmCC9xUOMWF8wMTcaGVaHLiyjXWWi+CBe4HdRx6FGid0C6ThY8gbku9UV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939815;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=X63/40047w2pmmIDG20rBlkwL81ZyPBoQHtSkwZjSmQ=;
	b=15EUyfMfEZtIVfMuHYWBQtEg3nPWoQtuxxDqnioPXJMeuFQT9PFMFvE1MoJ0sa8YMrTl
	 PPlarC/n7nvESHFnDYyKG1O0RzjFYuZJYZj54gWsj+beCzSJ5kJ0euwNQPiUj117fwojy
	 D3px6VTpRZaZ+KN+41lqsVY/DlOCus+V6Phrfc/WJAoKWoA50XOCQL/YWW7D8p8Lye4vI
	 b1r4jhzaiXbs2mmRM97JQS8ncsNwTbg8b/pmkdzstMrromcn2CsiAO7ugkV2+4UcEZBAw
	 /jFw7xqVe9u9OPv8tpy5YzxuTkuK2m1AJjU3gzW3FgRNq6xC/+WKTzXwRi6ExoZrdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QrHkWaHI;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29848606A31A;
	Thu, 10 Dec 2026 21:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29848606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QrHkWaHI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1796939813;
	bh=BfWerqpSkYjL7DjZo0ec0Od9zdLBCcTKwPYUzFUECkE=;
	h=Message-ID:Subject:From:To:Date:From;
	b=QrHkWaHIMom4N47kpaL4iLws3kilkzYf2sI9J87F8EOmO1m02nbC8pQ0Avu2qBE7q
	 s0IZ6F3Dxm7Cs7G2as64m/7iuC+CCmfqIsWV+B/00RcXiVCGX6nMpSg0gvuzjG7sak
	 9utu4kyb4DiDRKaOxraqmHJ3Bxh96i5sprv+lgRc=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id CE68B1C0486;
	Thu, 10 Dec 2026 16:56:52 -0500 (EST)
Message-ID: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
Subject: [GIT PULL] SCSI fixes for 7.4-rc6+
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Andrew Morton <akpm@linux-foundation.org>, Linus Torvalds
	 <torvalds@linux-foundation.org>
Cc: linux-scsi <linux-scsi@vger.kernel.org>, linux-kernel
	 <linux-kernel@vger.kernel.org>
Date: Thu, 10 Dec 2026 16:56:51 -0500
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The following changes since commit efd68f17acca65f581b9f2fa9ba50c8643ab544d=
:

  scsi: mpt3sas: Validate data_out size before SMP link-reset check (2026-1=
1-20 21:20:18 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-=
fixes

Signed-off-by: James E.J. Bottomley <James.Bottomley@HansenPartnership.com>

for you to fetch changes up to aa4c3f7f1c683cbe2da332774e439376d651faa0:

  scsi: target: core: Keep Block Limits VPD page 64 bytes without atomic wr=
ites (2026-12-06 00:08:39 -0500)

----------------------------------------------------------------
Note: my signing key has changed from P-256 to P-384 but the new key
should be in the kernel keyring (if not you can do DANE auto locate
again).  I know you are prone to yelling at people for changing gpg
keys, so I got AI to prod the NSA into thinking someone had found a
viable cube root attack and issue the P-256 warning so you couldn't
blame me for being forced to do this.

Fixes mostly in drivers.  The two core updates are a change to unsuspend
a device before resetting it (in case the link is powered down meaning
the reset gets lost) and one to bring consistency to the flag clearing
behaviour of requests that will get recycled.  The biggest driver change
is in qla2xx taking the port from the ISP so fix a Hyper-V problem where
INTx is always disabled (zero) during device passthrough and causes
failures.

----------------------------------------------------------------
Daniel Wade (1):
      scsi: target: iscsi: Queue login_work under sk_callback_lock

Hongyu Guo (1):
      scsi: leapraid: Bound the phy index used to update card links

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Lukas Herbolt (1):
      scsi: target: core: Keep Block Limits VPD page 64 bytes without atomi=
c writes

Nilesh Javali (1):
      scsi: qla2xxx: Take the port from ISP control/status

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block poo=
l

Vladimir Zapolskiy (1):
      scsi: core: Resume the device before an SG_SCSI_RESET reset

Xiangwu Lai (1):
      scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and=
 remove

Yaohan Li (1):
      scsi: ufs: core: Disable exception work before removing hwmon

Zakaria Belkadi (1):
      scsi: target: core: Reject emulated data-in commands with a data-out =
buffer

 drivers/scsi/leapraid/leapraid_transport.c |  9 ++++
 drivers/scsi/qla2xxx/qla_dbg.c             |  2 +-
 drivers/scsi/qla2xxx/qla_fw.h              |  5 +-
 drivers/scsi/qla2xxx/qla_os.c              | 75 ++++++++++++++++++++++++++=
++--
 drivers/scsi/scsi_error.c                  |  6 ++-
 drivers/scsi/scsi_lib.c                    |  7 ++-
 drivers/target/iscsi/iscsi_target_nego.c   |  4 +-
 drivers/target/target_core_alua.c          |  8 ++++
 drivers/target/target_core_pr.c            |  4 ++
 drivers/target/target_core_pscsi.c         |  5 +-
 drivers/target/target_core_sbc.c           |  8 ++++
 drivers/target/target_core_spc.c           | 34 +++++++++++++-
 drivers/target/target_core_user.c          |  7 ++-
 drivers/target/target_core_xcopy.c         |  4 ++
 drivers/ufs/core/ufshcd.c                  |  1 +
 drivers/ufs/host/ufs-sprd.c                |  8 ++++
 16 files changed, 170 insertions(+), 17 deletions(-)

With full diff below.

Regards,

James

---

diff --git a/drivers/scsi/leapraid/leapraid_transport.c b/drivers/scsi/leap=
raid/leapraid_transport.c
index 77ffbd6ddce4..d480b73c6446 100644
--- a/drivers/scsi/leapraid/leapraid_transport.c
+++ b/drivers/scsi/leapraid/leapraid_transport.c
@@ -1146,6 +1146,15 @@ void leapraid_transport_update_links(
 		return;
 	}
=20
+	if (phy_index >=3D topo_node->phys_num) {
+		dev_warn(&adapter->pdev->dev,
+			 "%s: phy index %u out of range, max %u\n",
+			 __func__, phy_index, topo_node->phys_num);
+		spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock,
+				       flags);
+		return;
+	}
+
 	card_phy =3D &topo_node->card_phy[phy_index];
 	card_phy->attached_hdl =3D hdl;
 	spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock, flags);
diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_dbg.=
c
index 196cfa8f8623..cdf7940eab53 100644
--- a/drivers/scsi/qla2xxx/qla_dbg.c
+++ b/drivers/scsi/qla2xxx/qla_dbg.c
@@ -10,7 +10,7 @@
  * ----------------------------------------------------------------------
  * |             Level            |   Last Value Used  |     Holes	|
  * ----------------------------------------------------------------------
- * | Module Init and Probe        |       0x0199       |                |
+ * | Module Init and Probe        |       0x019b       |                |
  * | Mailbox commands             |       0x1206       | 0x11a5-0x11ff	|
  * | Device Discovery             |       0x2134       | 0x2112-0x2115  |
  * |                              |                    | 0x2127-0x2128  |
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
index 3c412c7fb6fe..6d2c55967da2 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -2704,6 +2704,68 @@ static struct isp_operations qla29xx_isp_ops =3D {
 	.initialize_adapter	=3D qla2x00_initialize_adapter,
 };
=20
+/*
+ * Physical port from the ISP control/status register.
+ *
+ * The register is in the MMIO block mapped by iospace_config (BAR0 on
+ * 27xx/28xx/29xx, BAR1 on 25xx). Hyper-V does not emulate it, so it
+ * still names the port when DDA presents every function as function 0
+ * and forces PCI_INTERRUPT_PIN to 0.
+ *
+ * When PCI_INTERRUPT_PIN reads 0 (vfio, Hyper-V DDA), read the physical
+ * port: 27xx/28xx/29xx use ctrl_status[15:12] for port 0-3; the bit-15
+ * path sets port_no for 25xx and other FWI2; bits 14:12 are not a port
+ * number on 25xx. When the pin is valid, keep port_no from set_isp_flags(=
).
+ * portnum stays PCI_FUNC() from probe for IS_QLA83XX IDC.
+ * Read this after
+ * iospace_config() and before qla24xx_reset_risc() writes
+ * ctrl_status. Do not decrement.
+ */
+static void
+qla2x00_port_no_from_csrx(struct qla_hw_data *ha)
+{
+	struct device_reg_24xx __iomem *reg;
+	u32 csr, port;
+	u8 pin =3D 0;
+
+	if (!IS_FWI2_CAPABLE(ha) || IS_P3P_TYPE(ha) || !ha->iobase)
+		return;
+
+	pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &pin);
+	if (pin)
+		return;
+
+	reg =3D &ha->iobase->isp24;
+	csr =3D rd_reg_dword(&reg->ctrl_status);
+	if (csr =3D=3D ISP_REG_DISCONNECT)
+		return;
+
+	if (IS_QLA27XX(ha) || IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
+		port =3D (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
+		if (port > 3) {
+			ql_log_pci(ql_log_warn, ha->pdev, 0x019a,
+			    "port %u from ctrl_status=3D0x%x is out of range.\n",
+			    port, csr);
+			return;
+		}
+		ha->port_no =3D port;
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "port %u ctrl_status=3D0x%x replaces the INTx pin.\n",
+		    port, csr);
+		return;
+	}
+
+	ha->port_no =3D (csr & CSRX_FUNCTION) ? 1 : 0;
+	if (IS_QLA25XX(ha))
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "25xx port %u ctrl_status=3D0x%x replaces the INTx pin.\n",
+		    ha->port_no, csr);
+	else
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "INTx pin is 0; ctrl_status=3D0x%x port=3D%u.\n",
+		    csr, ha->port_no);
+}
+
 static inline void
 qla2x00_set_isp_flags(struct qla_hw_data *ha)
 {
@@ -2889,7 +2951,13 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
 		/* Get adapter physical port no from interrupt pin register. */
 		pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &ha->port_no);
 		if (ha->port_no =3D=3D 0) {
-			/* None of INT[A|B|C|D] may be virtualized by vfio */
+			/*
+			 * vfio and Hyper-V DDA clear or force the pin to 0;
+			 * PCI_FUNC() is not the physical port on quad adapters.
+			 * 25xx/27xx/28xx/29xx replace port_no from
+			 * ctrl_status in qla2x00_port_no_from_csrx() when
+			 * the INTx pin reads 0.
+			 */
 			ha->port_no =3D PCI_FUNC(ha->pdev->devfn);
 		} else if (IS_QLA25XX(ha) || IS_QLA2031(ha) || IS_QLA27XX(ha) ||
 			   IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
@@ -3256,7 +3324,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct =
pci_device_id *id)
 		ha->mr.host_info_resend =3D false;
 		ha->mr.hinfo_resend_timer_tick =3D QLAFX00_HINFO_RESEND_INTERVAL;
 	} else if (IS_QLA27XX(ha)) {
-		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
 		req_length =3D REQUEST_ENTRY_CNT_83XX;
@@ -3273,7 +3340,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct =
pci_device_id *id)
 		ha->nvram_conf_off =3D ~0;
 		ha->nvram_data_off =3D ~0;
 	} else if (IS_QLA28XX(ha)) {
-		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
 		req_length =3D REQUEST_ENTRY_CNT_83XX;
@@ -3290,7 +3356,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct =
pci_device_id *id)
 		ha->nvram_conf_off =3D ~0;
 		ha->nvram_data_off =3D ~0;
 	} else if (IS_QLA29XX(ha)) {
-		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
 		req_length =3D REQUEST_ENTRY_CNT_83XX;
@@ -3327,6 +3392,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct =
pci_device_id *id)
 	if (ret)
 		goto iospace_config_failed;
=20
+	qla2x00_port_no_from_csrx(ha);
+
 	ql_log_pci(ql_log_info, pdev, 0x001d,
 	    "Found an ISP%04X irq %d iobase 0x%p.\n",
 	    pdev->device, pdev->irq, ha->iobase);
diff --git a/drivers/scsi/scsi_error.c b/drivers/scsi/scsi_error.c
index 75442d60c30e..5fc78210f0fa 100644
--- a/drivers/scsi/scsi_error.c
+++ b/drivers/scsi/scsi_error.c
@@ -2539,7 +2539,7 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user =
*arg)
 	struct Scsi_Host *shost =3D dev->host;
 	struct request *rq;
 	unsigned long flags;
-	int error =3D 0, val;
+	int error =3D 0, val, dev_pm_err;
 	enum scsi_disposition rtn;
=20
 	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
@@ -2570,6 +2570,8 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user =
*arg)
=20
 	scmd->sc_data_direction		=3D DMA_BIDIRECTIONAL;
=20
+	dev_pm_err =3D scsi_autopm_get_device(dev);
+
 	spin_lock_irqsave(&shost->host_lock, flags);
 	shost->tmf_in_progress =3D 1;
 	spin_unlock_irqrestore(&shost->host_lock, flags);
@@ -2620,6 +2622,8 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user =
*arg)
 	wake_up(&shost->host_wait);
 	scsi_run_host_queues(shost);
=20
+	if (!dev_pm_err)
+		scsi_autopm_put_device(dev);
 	kfree(rq);
=20
 out_put_autopm_host:
diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index ab39514cc0c6..3d9ef83d3d10 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -1976,8 +1976,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ct=
x *hctx,
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result =3D DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1989,8 +1988,8 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ct=
x *hctx,
 		 * we hit an error, as we will never see this command
 		 * again.
 		 */
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
+
 		scsi_run_queue_async(sdev);
 		break;
 	}
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscs=
i/iscsi_target_nego.c
index ccd468e26fb9..9bd4a6a0d9d7 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -715,12 +715,12 @@ static void iscsi_target_sk_state_change(struct sock =
*sk)
 		pr_debug("iscsi_target_sk_state_change got failed state\n");
 		set_bit(LOGIN_FLAGS_CLOSED, &conn->login_flags);
 		state =3D test_bit(LOGIN_FLAGS_INITIAL_PDU, &conn->login_flags);
+		if (!state)
+			schedule_delayed_work(&conn->login_work, 0);
 		write_unlock_bh(&sk->sk_callback_lock);
=20
 		orig_state_change(sk);
=20
-		if (!state)
-			schedule_delayed_work(&conn->login_work, 0);
 		return;
 	}
 	write_unlock_bh(&sk->sk_callback_lock);
diff --git a/drivers/target/target_core_alua.c b/drivers/target/target_core=
_alua.c
index 17386c96de13..59ed713f4346 100644
--- a/drivers/target/target_core_alua.c
+++ b/drivers/target/target_core_alua.c
@@ -63,6 +63,10 @@ target_emulate_report_referrals(struct se_cmd *cmd)
 	unsigned char *buf;
 	u32 rd_len =3D 0, off;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 4) {
 		pr_warn("REPORT REFERRALS allocation length %u too"
 			" small\n", cmd->data_length);
@@ -144,6 +148,10 @@ target_emulate_report_target_port_groups(struct se_cmd=
 *cmd)
 	u32 rd_len =3D 0, off;
 	int ext_hdr =3D (cmd->t_task_cdb[1] & 0x20);
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Skip over RESERVED area to first Target port group descriptor
 	 * depending on the PARAMETER DATA FORMAT type..
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_p=
r.c
index 0f2ff9d42150..7b0a32876610 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -4167,6 +4167,10 @@ target_scsi3_emulate_pr_in(struct se_cmd *cmd)
 	u8 sa =3D cmd->t_task_cdb[1] & 0x1f;
 	sense_reason_t ret;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Following spc2r20 5.5.1 Reservations overview:
 	 *
diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_cor=
e_pscsi.c
index fd1b82fc7290..399deddbcafe 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -600,9 +600,10 @@ static void pscsi_complete_cmd(struct se_cmd *cmd, u8 =
scsi_status,
=20
 	/*
 	 * Hack to make sure that Write-Protect modepage is set if R/O mode is
-	 * forced.
+	 * forced. A data-out buffer may contain pages taken without write
+	 * access: leave it alone.
 	 */
-	if (!cmd->data_length)
+	if (!cmd->data_length || cmd->data_direction =3D=3D DMA_TO_DEVICE)
 		goto after_mode_sense;
=20
 	if (((cdb[0] =3D=3D MODE_SENSE) || (cdb[0] =3D=3D MODE_SENSE_10)) &&
diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_=
sbc.c
index 560e62cef7dd..d50be66d32b9 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -38,6 +38,10 @@ sbc_emulate_readcapacity(struct se_cmd *cmd)
 	unsigned char buf[8];
 	u32 blocks;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * SBC-2 says:
 	 *   If the PMI bit is set to zero and the LOGICAL BLOCK
@@ -82,6 +86,10 @@ sbc_emulate_readcapacity_16(struct se_cmd *cmd)
 	unsigned char buf[32];
 	unsigned long long blocks =3D dev->transport->get_blocks(dev);
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, sizeof(buf));
 	put_unaligned_be64(blocks, &buf[0]);
 	put_unaligned_be32(dev->dev_attrib.block_size, &buf[8]);
diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_=
spc.c
index b70e81af867e..904e9a6b0a1e 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -598,7 +598,15 @@ spc_emulate_evpd_b0(struct se_cmd *cmd, unsigned char =
*buf)
 	 */
 	put_unaligned_be64(dev->dev_attrib.max_write_same_len, &buf[36]);
=20
-	put_unaligned_be16(40, &buf[2]);
+	/*
+	 * The thin provisioning fields end at byte 43, but the SCSI disk
+	 * driver only reads them if the page is at least 64 bytes long
+	 * (see sd_read_block_limits()). Keep declaring the full page
+	 * length including the (zeroed) atomic write fields when atomic
+	 * writes are not supported, as was done before atomic write
+	 * support was added.
+	 */
+	put_unaligned_be16(60, &buf[2]);
=20
 try_atomic:
 	/*
@@ -761,6 +769,10 @@ spc_emulate_inquiry(struct se_cmd *cmd)
 	int p;
 	int len =3D 0;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf =3D kzalloc(SE_INQUIRY_BUF, GFP_KERNEL);
 	if (!buf) {
 		pr_err("Unable to allocate response buffer for INQUIRY\n");
@@ -1052,6 +1064,10 @@ static sense_reason_t spc_emulate_modesense(struct s=
e_cmd *cmd)
 	int ret;
 	int i;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_MODE_PAGE_BUF);
=20
 	/*
@@ -1230,6 +1246,10 @@ static sense_reason_t spc_emulate_request_sense(stru=
ct se_cmd *cmd)
 	bool desc_format =3D target_sense_desc_format(cmd->se_dev);
 	u16 sense_code =3D NO_ADDITIONAL_SENSE_INFORMATION;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_SENSE_BUF);
=20
 	if (cdb[1] & 0x01) {
@@ -1266,6 +1286,10 @@ sense_reason_t spc_emulate_report_luns(struct se_cmd=
 *cmd)
 	u32 lun_count =3D 0, offset =3D 8;
 	__be32 len;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf =3D transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !buf)
 		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2266,6 +2290,10 @@ spc_emulate_report_supp_op_codes(struct se_cmd *cmd)
 	if (!cmd->se_dev->dev_attrib.emulate_rsoc)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	rbuf =3D transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !rbuf) {
 		ret =3D TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2375,6 +2403,10 @@ spc_emulate_report_id_info(struct se_cmd *cmd)
 	u8 *cdb =3D cmd->t_task_cdb;
 	sense_reason_t rc;
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	switch ((cdb[10] >> 1)) {
 	case 2:
 		rc =3D spc_fill_pd_text_id_info(cmd, cdb);
diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core=
_user.c
index 07b514678176..d258257e4988 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1960,7 +1960,9 @@ static int tcmu_open(struct uio_info *info, struct in=
ode *inode)
 	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
 		return -EBUSY;
=20
+	mutex_lock(&udev->cmdr_lock);
 	udev->inode =3D inode;
+	mutex_unlock(&udev->cmdr_lock);
=20
 	pr_debug("open\n");
=20
@@ -2001,6 +2003,7 @@ static int tcmu_release(struct uio_info *info, struct=
 inode *inode)
 	if (freed && list_empty(&udev->tmr_queue))
 		run_qfull_queue(udev, false);
=20
+	udev->inode =3D NULL;
 	mutex_unlock(&udev->cmdr_lock);
=20
 	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
@@ -3256,7 +3259,9 @@ static void find_free_blocks(void)
=20
 		/* Here will truncate the data area from off */
 		off =3D udev->data_off + (loff_t)start * udev->data_blk_size;
-		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
+		/* All VMAs are closed before the last fput calls tcmu_release(). */
+		if (udev->inode)
+			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
=20
 		mutex_unlock(&udev->cmdr_lock);
=20
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_cor=
e_xcopy.c
index 9e5e94f3aa5d..62d42944c07b 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -1016,6 +1016,10 @@ sense_reason_t target_do_receive_copy_results(struct=
 se_cmd *se_cmd)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 	}
=20
+	/* A data-out buffer may contain pages taken without write access. */
+	if (se_cmd->data_direction =3D=3D DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	pr_debug("Entering target_do_receive_copy_results: SA: 0x%02x, List ID:"
 		" 0x%02x, AL: %u\n", sa, list_id, se_cmd->data_length);
=20
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ddc953b45ce9..dfe7a25ab88e 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -11002,6 +11002,7 @@ void ufshcd_remove(struct ufs_hba *hba)
 {
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
+	disable_work_sync(&hba->eeh_work);
 	ufs_hwmon_remove(hba);
 	ufs_bsg_remove(hba);
 	ufs_rpmb_remove(hba);
diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index 6862250c542e..30acbfe6c3ad 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -266,6 +266,13 @@ static int ufs_sprd_n6_init(struct ufs_hba *hba)
 	return 0;
 }
=20
+static void ufs_sprd_n6_exit(struct ufs_hba *hba)
+{
+	struct ufs_sprd_priv *priv =3D ufs_sprd_get_priv_data(hba);
+
+	regulator_disable(priv->vregi[SPRD_UFS_VDD_MPHY].vreg);
+}
+
 static int ufs_sprd_n6_phy_init(struct ufs_hba *hba)
 {
 	int ret =3D 0;
@@ -394,6 +401,7 @@ static struct ufs_sprd_priv n6_ufs =3D {
 	.ufs_hba_sprd_vops =3D {
 		.name =3D "sprd,ums9620-ufs",
 		.init =3D ufs_sprd_n6_init,
+		.exit =3D ufs_sprd_n6_exit,
 		.hce_enable_notify =3D sprd_ufs_n6_hce_enable_notify,
 		.pwr_change_notify =3D sprd_ufs_pwr_change_notify,
 		.hibern8_notify =3D sprd_ufs_n6_h8_notify,
