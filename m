Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371659;
	b=tutAmRDEEMNmEJNRGCMnu9f2FFDRxsV328SyWM52Zhz9wvXUxDBBxZbVRUBdHyI8hs5g
	 o+96s8pvotO46RnAo0UcdoquXsUkeiyzwQNzpjrXdfeD0f56EuA1E/f7WzM3RrrHdnOqg
	 IiHIThNaCS8YX5VbwGhcY1+T5srDNR8Vbpz2t0T1lSs5huBVf4Xfjjls8yj0X+JwpS2IV
	 uMmQBH2/sHRMwVlzOTMXzFwEfbBg9yJhpCFevelFwvzsPs9tTL6OkJ0UO7luNW1d4QHb0
	 YE6f3viOkGprqX0qo1cRrnOzweKcngG8ZkKMzOkpsDGCHUXpQlY5AlwnWlIiVwkCQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
	b=hn40Y88VOKu5fDlmT/aM1+5AWJUE6N1LvwmnM9xOMgn7Yweji1yuwmIh2GgHdVrUc2Et
	 vYNw7Wu5smNsSy5QscekLTqSMFAeEr4azLu9omOfSWSZSRcQLREws6/rIEiB3chpZawWl
	 Wd3pa6d78KmHfcWRFdN1HKql77s3EBbHFYhrzC30fL55k9/orR74w9q35Dy3H//Okosqf
	 mVWIbAstwAErz3w/+TPV42fwQIGYwBZCtQ9eTmyRguoQNNiPl0N5GKoE9ygA6MxYpI/Ft
	 ZpVaPZuay/y7duhzfKIrj0GZlPdHOuo0PyJQlInkpY4xsW+OYKJd44qa1cNIP+k+KhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P6CNq/qp";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD3860A2625
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD3860A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6CNq/qp
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71e04410623so945784eaf.3
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371657; x=1797976457; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
        b=P6CNq/qpw9GP8oh0T0/Pl4fZQ0KM5GgX4asbPrA6In5VVqqXITEBEPOzNNl9Lu/jOZ
         5Z9/qlq69fUxjgpnXOdxmjvyfKTuLI/vOZRinKVnVTneMUcNvjjszkG10lK72hl0mnyx
         NaTnr1eqMkrkm2ieo/rsMOb7ugoTxvdtKhpgkBYoxUItKhlzjjdEyrQ7loZINu60oZ77
         75oEMNp8fviWrI3rg3oesyxTCd5bS5vhh1V6B6i+g2VjWzJ/XRYNAQStxlmNSiEtszKL
         HLih+bwCmFSPzwUMb6SdSqqKhY3LMsPn8ERD+AxX5am3yix1FAFQxlk8AJiGyaKsr5Rs
         VciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371657; x=1797976457;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
        b=EQpDFXZSUiJku2Jwpw3idZWiu6c1zkYwaN73QqXImNpF1AMuHVRbXd0019b12aV6ec
         LvQaosadthMAfKWwfwhBAEjG30e4IlOI8wJc48s5y7+X2mNKsy7HYzWESn2k7vPdSMFU
         K5/htWvZiagioTqMgo6LDF454UXxxC0/eJldPBZJNklgbDaSa8LsOHbK86ODaRkWCxAR
         awW7lezskRxsS+f1rbhOQWeSAGlwYW8vr8WdoBXVz9ZB8+FiKGnJPm4hw9mm2bN9nTEU
         EaXwOACbcps4X8fPDu+wdPm+OKGFZ1N+Y1p8gBDIIUq4Gf5tLUafKN5zHVrEZGKWjH72
         i4aQ==
X-Forwarded-Encrypted: i=1; AL+hErHf99eQ0GgSPaGAvBD41jACivRyuVs3vMM5GR6rjPgTX0KgOoeOwgl76vfVmKmsfFD4ovVUXhxYEcel@vger.kernel.org
X-Gm-Message-State: AB4q+uGxLE1lgeT26zljwGTTETvREJekX5r8NCC9nsAiQlgquHXjCwcl
	2onxa7N3H9oDrxDbTAzFbvuS+uzg10vq4scXXpWHaY99L8Ns+vRl4qC4UOqHsF4GO5nKmgdACUc
	KwhrYRuxuui9Yiw==
X-Received: from iohg7-n1.prod.google.com ([2002:a05:6602:a647:10b0:9ea:27fe:e46e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:7087:20b0:71b:1c49:5f21 with SMTP id 006d021491bc7-71f66622d97mr394362eaf.30.1797371657160;
 Tue, 15 Dec 2026 13:54:17 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:53 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-8-dmatlack@google.com>
Subject: [PATCH v3 07/20] PCI: Save PCIe state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save and restore the PCIe capability control registers through the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

Drop the save buffer that quirk_intel_qat_vf_cap() builds by hand. The
quirk handles a device whose PCIe capability is missing from the
capability list: it finds the capability and sets pdev->pcie_cap. The
core allocated the PCIe save buffer only if
pci_find_capability(PCI_CAP_ID_EXP) found the capability, which it never
does on such a device, so the quirk had to build the buffer itself. The
registers are now reserved based on pci_is_pcie() instead, which the
quirk makes true, so the device gets saved state like any other PCIe
device.

The private buffer is an opaque array of u16s whose layout is a contract
between pci_save_pcie_state() and pci_restore_pcie_state(). Anything
else that needs to touch the saved state has to know that contract, e.g.
pci_update_aspm_saved_state() hard-codes that cap[1] is LNKCTL, and
pcie_update_saved_devctl() that DEVCTL comes first. Indexing the saved
state by configuration space offset removes the coupling, so convert
both to pci_saved_config_get_word() and pci_saved_config_set_word().

Describe the registers in pcie_saved_regs[] and drive the reservation
in pci_reserve_pcie_state() and the save and restore loops from it, so
that all three agree on which registers are included.

Keep using pcie_capability_read_word() and pcie_capability_write_word()
to access the hardware. Reserve only the registers the device
implements, which those accessors skipped anyway: the PCIe capability of
a device that implements fewer registers, e.g. a version 1 capability,
may be followed directly by another capability, whose registers must not
be reserved as part of it. Make pcie_capability_reg_implemented()
available to the rest of the PCI core for this. It does not cover
PCI_EXP_SLTCTL2, so that register is still never saved or restored. Save
and restore only the registers that were reserved, which also skips any
whose reservation was refused.

Likewise, skip pci_update_aspm_saved_state() unless the device
implements the Link Control register. This also covers a device without
a PCIe capability, whose pcie_cap of 0 would otherwise point into the
saved header.

Make pci_save_pcie_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCIe save buffer is missing. If the saved config store
could not be allocated, which is reported once during device setup, skip
the PCIe registers when saving, restoring, or updating the saved state.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/access.c    |   2 +-
 drivers/pci/pci.c       | 114 +++++++++++++++++++++++-----------------
 drivers/pci/pci.h       |   1 +
 drivers/pci/pcie/aspm.c |  16 +++---
 drivers/pci/quirks.c    |  30 +----------
 5 files changed, 77 insertions(+), 86 deletions(-)

diff --git a/drivers/pci/access.c b/drivers/pci/access.c
index b123da16b63b..f30fc9a04b9e 100644
--- a/drivers/pci/access.c
+++ b/drivers/pci/access.c
@@ -383,7 +383,7 @@ bool pcie_cap_has_rtctl(const struct pci_dev *dev)
 	       type == PCI_EXP_TYPE_RC_EC;
 }
 
-static bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos)
+bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos)
 {
 	if (!pci_is_pcie(dev))
 		return false;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 83a0e412b173..1b4028de81c1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1816,7 +1816,22 @@ int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state)
 }
 EXPORT_SYMBOL(pci_set_power_state_locked);
 
-#define PCI_EXP_SAVE_REGS	7
+/*
+ * PCIe capability registers saved and restored by the PCI core. Only the
+ * registers a device implements are reserved, since the PCIe capability of a
+ * device that implements fewer of them, e.g. a version 1 capability, may be
+ * followed directly by another capability. Registers that are not reserved
+ * are neither saved nor restored.
+ */
+static const u16 pcie_saved_regs[] = {
+	PCI_EXP_DEVCTL,
+	PCI_EXP_LNKCTL,
+	PCI_EXP_SLTCTL,
+	PCI_EXP_RTCTL,
+	PCI_EXP_DEVCTL2,
+	PCI_EXP_LNKCTL2,
+	PCI_EXP_SLTCTL2,
+};
 
 static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
 						       u16 cap, bool extended)
@@ -1840,41 +1855,49 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
 	return _pci_find_saved_cap(dev, cap, true);
 }
 
-static int pci_save_pcie_state(struct pci_dev *dev)
+static void pci_save_pcie_state(struct pci_dev *dev)
 {
-	int i = 0;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	unsigned int i;
+	u16 val;
 
 	if (!pci_is_pcie(dev))
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+		int pos = dev->pcie_cap + reg;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
+		if (!pci_saved_config_reserved(dev, pos))
+			continue;
+
+		pcie_capability_read_word(dev, reg, &val);
+		pci_saved_config_set_word(dev, pos, val);
+	}
 
 	pci_save_aspm_l1ss_state(dev);
 	pci_save_ltr_state(dev);
+}
 
-	return 0;
+static void pci_reserve_pcie_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	if (!pci_is_pcie(dev))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+
+		if (!pcie_capability_reg_implemented(dev, reg))
+			continue;
+
+		pci_saved_config_reserve(dev, dev->pcie_cap + reg, sizeof(u16));
+	}
 }
 
 static void pci_restore_pcie_state(struct pci_dev *dev)
 {
-	int i = 0;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	unsigned int i;
 
 	/*
 	 * Restore max latencies (in the LTR capability) before enabling
@@ -1883,8 +1906,7 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	pci_restore_ltr_state(dev);
 	pci_restore_aspm_l1ss_state(dev);
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pci_is_pcie(dev) || !pci_saved_config_available(dev))
 		return;
 
 	/*
@@ -1894,32 +1916,33 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	 */
 	pci_bridge_reconfigure_ltr(dev);
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+		int pos = dev->pcie_cap + reg;
+		u16 val;
+
+		if (!pci_saved_config_reserved(dev, pos))
+			continue;
+
+		val = pci_saved_config_get_word(dev, pos);
+		pcie_capability_write_word(dev, reg, val);
+	}
 }
 
 /*
  * Update the saved copy of the Device Control register after changing it, so
- * that pci_restore_state() doesn't put back a stale value.  Device Control is
- * the first register saved by pci_save_pcie_state().
+ * that pci_restore_state() doesn't put back a stale value.
  */
 static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *devctl;
+	int pos = dev->pcie_cap + PCI_EXP_DEVCTL;
+	u16 devctl;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pci_is_pcie(dev) || !pci_saved_config_available(dev))
 		return;
 
-	devctl = (u16 *)&save_state->cap.data[0];
-	*devctl = (*devctl & ~clear) | set;
+	devctl = pci_saved_config_get_word(dev, pos);
+	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
 static int pci_save_pcix_state(struct pci_dev *dev)
@@ -1974,9 +1997,7 @@ int pci_save_state(struct pci_dev *dev)
 	}
 	dev->state_saved = true;
 
-	i = pci_save_pcie_state(dev);
-	if (i != 0)
-		return i;
+	pci_save_pcie_state(dev);
 
 	i = pci_save_pcix_state(dev);
 	if (i != 0)
@@ -3767,10 +3788,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
 	int error;
 
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_EXP,
-					PCI_EXP_SAVE_REGS * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI Express save buffer\n");
+	pci_reserve_pcie_state(dev);
 
 	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
 	if (error)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 000ac60b8dfe..ad0ae5fd0f14 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -128,6 +128,7 @@ extern struct mutex pci_rescan_remove_lock;
 bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
 bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
+bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos);
 
 /* Standard Capability finder */
 /**
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..ba096fb4d5a6 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -324,26 +324,24 @@ static int policy_to_clkpm_state(struct pcie_link_state *link)
 
 static void pci_update_aspm_saved_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap, lnkctl, aspm_ctl;
+	u16 lnkctl, aspm_ctl;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pcie_capability_reg_implemented(dev, PCI_EXP_LNKCTL) ||
+	    !pci_saved_config_available(dev))
 		return;
 
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl);
 
 	/*
-	 * Update ASPM and CLKREQ bits of LNKCTL in save_state. We only
+	 * Update ASPM and CLKREQ bits of LNKCTL in the saved state. We only
 	 * write PCI_EXP_LNKCTL_CCC during enumeration, so it shouldn't
-	 * change after being captured in save_state.
+	 * change after being captured in the saved state.
 	 */
 	aspm_ctl = lnkctl & (PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
 	lnkctl &= ~(PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
 
-	/* Depends on pci_save_pcie_state(): cap[1] is LNKCTL */
-	cap = (u16 *)&save_state->cap.data[0];
-	cap[1] = lnkctl | aspm_ctl;
+	pci_saved_config_set_word(dev, dev->pcie_cap + PCI_EXP_LNKCTL,
+				  lnkctl | aspm_ctl);
 }
 
 static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index fb3c5d517f91..191b722ab612 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5665,10 +5665,9 @@ int pci_dev_specific_disable_acs_redir(struct pci_dev *dev)
  */
 static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 {
-	int pos, i = 0, ret;
+	int pos, ret;
 	u8 next_cap;
-	u16 reg16, *cap;
-	struct pci_cap_saved_state *state;
+	u16 reg16;
 
 	/* Bail if the hardware bug is fixed */
 	if (pdev->pcie_cap || pci_find_capability(pdev, PCI_CAP_ID_EXP))
@@ -5699,10 +5698,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 	pci_read_config_word(pdev, pos, &reg16);
 	if (reg16 == (0x0000 | PCI_CAP_ID_EXP)) {
 		u32 status;
-#ifndef PCI_EXP_SAVE_REGS
-#define PCI_EXP_SAVE_REGS     7
-#endif
-		int size = PCI_EXP_SAVE_REGS * sizeof(u16);
 
 		pdev->pcie_cap = pos;
 		pci_read_config_word(pdev, pos + PCI_EXP_FLAGS, &reg16);
@@ -5714,27 +5709,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
 		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
 			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
-
-		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
-			return;
-
-		/* Save PCIe cap */
-		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
-		if (!state)
-			return;
-
-		state->cap.cap_nr = PCI_CAP_ID_EXP;
-		state->cap.cap_extended = 0;
-		state->cap.size = size;
-		cap = (u16 *)&state->cap.data[0];
-		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
-		hlist_add_head(&state->next, &pdev->saved_cap_space);
 	}
 }
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x443, quirk_intel_qat_vf_cap);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

