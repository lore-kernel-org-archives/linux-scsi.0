Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371671;
	b=4rF8N9uJnfLx9OhNldcjhuA9CwfRIc3GmgtWKSTdLNS+tBqyb1zuPfvtI4sMvIKCAF0s
	 iSXIeoqcRPKXHfBnZbNPtnkW6bKmUUR3fUh/+jklJQkXPXrmRadWD9OTEe4MgyFf8ExO+
	 9t4zEzQzj4iqsOv9YnXxWsDJRupzUfE/qqQF2m4/TXDyZJaCpzyAAuVIdb0jJhWmxFUd9
	 XZDzEkjogEgPvSzST/InR2PUjeGmHB3Lm7149rzvG+Er37Pj/DNczCShcJiHBYgoRNRUr
	 hXLd8S79vVsvQgpepuZCvNCTnRu0A7My3BpECyY1y3fN7mcf2VT75vCiSbJLSB5isZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
	b=2y26+aVB6mx5bS63xtqPI8OA0Q0TBLKSW8L6SLtVN0+Zg9Hm7itzmzxYhw8khiYygtpi
	 MOjaS7YGc6SvcBX1mcJDT/DG7LBrUjhMP+CaILPBPeZ2eknVuUMFUM2oQit6M2D7Ifk7m
	 0BZD5l+/X8vN2TR5OBsVufhPGQJttIEm55jGsbfDEkFMTJATQYfGS0zuy9u8o4zpjh8ZT
	 iU4gf1sgPOYq3z9mMuSy++E89FJ+5jIMXVNoty93n98PyMJp+5HLtJwKOv5lDTViMGOM4
	 r9DAXGxMmWPGiHyXqR7GbslGXLXYiYF2sVAGlNBhWlX/oWVC9ATefcvVF/9d+OqyvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E5/haWGC";
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7791360A6F5E
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7791360A6F5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E5/haWGC
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71b270fa756so1512591eaf.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371669; x=1797976469; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
        b=E5/haWGCNjNkx+5IPtmUV/GiYPWUac2BoDBhjb4EaetGyM3q7WsNvfSQXralXKBEqa
         x1OZk7BqeDJjshlLEhk6Q2HIS++WFYvt6BN8+ofcYYZK6QhgueXKaXi8IHE4gV9nimG0
         VbKtLJR1+QzkUC0j+WWeCQBgovKDXAa1qsPtmsU+GZmtxQv0uyUAJjt/cRESUdKHyq7z
         JVb5BayPWz2Mv29KiuzcKkbMvujjOrKjRAULaFuadFBVnSeBZzJzJLjnUUDVZTjBujli
         7SLVRIsuirlUyckrjjMTqhVpLvMzczCcfOsvb/xhKCNNZZiRjbP81j+0jqdhiR/6rPE7
         h27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371669; x=1797976469;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
        b=257wikjM4HW1F++GVUplmAWOwuwBHZROcdy+7Isr3MnMGa+C43MYWWFpTlH3zhf6aB
         gS9RdPDuyV0Q0YNvPfmar1EDrY9aiZJLA02hffBB/yqS149kBlBFOn4xnnVCl2yMVyBQ
         KONyzAWF9jrALpbgT5AiLNqLxSrAltQtnaE/85FoeRMaYIUNNJRy0EWmU0Ej9jT1hG/3
         EPKlEqPq0smYpIUdggf4SlgRL4CDDpI7hq+X72I62U0nC1d+zjlRzC6ezJ3MF1PXHaPb
         9SMKroESE/yuWujxnbHT9CZwEd/XPFCR/RXBLhK7xb+CYkmaOs1OSLRnY3ZAL1XzQYbo
         o64w==
X-Forwarded-Encrypted: i=1; AL+hErHO2adgfCoOA4Ai7/tGP9UOOkZ/lyuhRYLMFcMNJxx7BPgrJL0SB1LkDecF4wdGCVlRCgjVjBEEEKlV@vger.kernel.org
X-Gm-Message-State: AB4q+uETONNgiyxJkXDimtgr22VSK3AFdLgScM/MI8SIxS57YUgbJ0Rp
	HmmppqxFehZsySUv9UwTxyrNqnVYOZ7p7c8V7NDV7Ysl41eiJc4xdcf7R9WV0g3z9FDdAnii0xN
	FJ3mNrS4E1CpTuw==
X-Received: from iobz27.prod.google.com ([2002:a05:6602:a7db:b0:9c4:c2b7:385f])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1795:b0:71a:f754:a235 with SMTP id 006d021491bc7-71f6ebbef14mr410930eaf.73.1797371669328;
 Tue, 15 Dec 2026 13:54:29 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:04 +0000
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
Message-ID: <20261215215406.985352-19-dmatlack@google.com>
Subject: [PATCH v3 18/20] PCI: Save reserved capability registers in a single pass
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

Save every reserved capability register in pci_save_state() with one
walk of the reservation bitmap instead of a save function per
capability. Every capability now reserves its registers during device
setup, so the bitmap already records exactly which configuration space
DWORDs need to be read.

Delete pci_save_pcie_state(), pci_save_pcix_state(), pci_save_ltr_state(),
pci_save_aer_state(), pci_save_ptm_state(), pci_save_tph_state(),
pci_save_dpc_state() and pci_save_vc_state(), along with the PCI_VC_SAVE
arm of the Virtual Channel walker.

Keep pci_save_aspm_l1ss_state(), which also saves the parent's L1SS
registers into the parent's store, and call it from pci_save_state()
instead of the deleted pci_save_pcie_state(). Keep pci_save_acs_state()
too, but only for pci_enable_acs(), which refreshes the saved ACS
registers after a driver binds.

The walk reads raw DWORDs, where pci_save_pcie_state() used
pcie_capability_read_word(). Only the PCIe capability registers the
device implements are reserved, and the accessor reads those raw too, so
their saved values are unchanged.

Skip a Downstream Port's L1SS Control registers in the walk. The device
below the port saves them, through pci_save_aspm_l1ss_state(), and
pcie_config_aspm_link() saves them again through that device when it
changes them. The port's own pci_save_state() never saved them, and
doing so would race with those updates. Record that a port's L1SS
registers are saved this way in a new l1ss_saved_by_child flag in struct
pci_saved_config, which fits in existing padding.

Every other capability was already saved a DWORD at a time by
pci_saved_config_save_word() and pci_saved_config_save_dword(), so its
saved values are unchanged. Capabilities whose save function had a
runtime guard, e.g. TPH only saved its registers while TPH was enabled,
now get a few extra configuration space reads; restore keeps those
guards.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 55 ++++++++----------------------------
 drivers/pci/pci.h          | 11 +-------
 drivers/pci/pcie/aer.c     | 14 +--------
 drivers/pci/pcie/aspm.c    | 26 ++++++-----------
 drivers/pci/pcie/dpc.c     |  9 ------
 drivers/pci/pcie/ptm.c     |  8 ------
 drivers/pci/saved-config.c | 58 +++++++++++++++++++++++++++++++++++---
 drivers/pci/tph.c          | 22 ---------------
 drivers/pci/vc.c           | 45 ++++++-----------------------
 include/linux/pci.h        |  4 +++
 10 files changed, 88 insertions(+), 164 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 8ab5acf4f3ea..5569aec9bd32 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1132,7 +1132,9 @@ static void pci_reserve_acs_state(struct pci_dev *dev)
  * @dev: the PCI device
  *
  * Record the ACS configuration currently programmed in hardware so that
- * pci_restore_acs_state() can reapply it after a reset.
+ * pci_restore_acs_state() can reapply it after a reset. pci_save_state()
+ * saves these registers along with every other reserved register, so this is
+ * only needed to refresh them outside of pci_save_state().
  */
 static void pci_save_acs_state(struct pci_dev *dev)
 {
@@ -1868,29 +1870,6 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
 	return _pci_find_saved_cap(dev, cap, true);
 }
 
-static void pci_save_pcie_state(struct pci_dev *dev)
-{
-	unsigned int i;
-	u16 val;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
-		u16 reg = pcie_saved_regs[i];
-		int pos = dev->pcie_cap + reg;
-
-		if (!pci_saved_config_reserved(dev, pos))
-			continue;
-
-		pcie_capability_read_word(dev, reg, &val);
-		pci_saved_config_set_word(dev, pos, val);
-	}
-
-	pci_save_aspm_l1ss_state(dev);
-	pci_save_ltr_state(dev);
-}
-
 static void pci_reserve_pcie_state(struct pci_dev *dev)
 {
 	unsigned int i;
@@ -1958,17 +1937,6 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static void pci_save_pcix_state(struct pci_dev *dev)
-{
-	int pos;
-
-	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!pos)
-		return;
-
-	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
-}
-
 static void pci_reserve_pcix_state(struct pci_dev *dev)
 {
 	int pos;
@@ -2007,14 +1975,15 @@ int pci_save_state(struct pci_dev *dev)
 	}
 	dev->state_saved = true;
 
-	pci_save_pcie_state(dev);
-	pci_save_pcix_state(dev);
-	pci_save_dpc_state(dev);
-	pci_save_aer_state(dev);
-	pci_save_ptm_state(dev);
-	pci_save_tph_state(dev);
-	pci_save_acs_state(dev);
-	pci_save_vc_state(dev);
+	pci_saved_config_save_all(dev);
+
+	/*
+	 * L1SS is the one capability whose state is not saved entirely in
+	 * this device's store: a device's L1 substates only take effect if
+	 * its upstream port is programmed to match, so the two are saved and
+	 * restored together.
+	 */
+	pci_save_aspm_l1ss_state(dev);
 
 	return 0;
 }
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index f41812d1bd48..3f60f00b538d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -281,6 +281,7 @@ bool pci_saved_config_available(struct pci_dev *dev);
 int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
 			     unsigned int len);
 bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_all(struct pci_dev *dev);
 void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off);
 void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off);
 void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off);
@@ -374,7 +375,6 @@ void pci_vpd_init(struct pci_dev *dev);
 extern const struct attribute_group pci_dev_vpd_attr_group;
 
 /* PCI Virtual Channel */
-void pci_save_vc_state(struct pci_dev *dev);
 void pci_restore_vc_state(struct pci_dev *dev);
 void pci_reserve_vc_state(struct pci_dev *dev);
 
@@ -956,7 +956,6 @@ struct rcec_ea {
 #endif
 
 #ifdef CONFIG_PCIE_DPC
-void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
 void dpc_process_error(struct pci_dev *pdev);
@@ -964,7 +963,6 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
 unsigned int dpc_tlp_log_len(struct pci_dev *dev);
 #else
-static inline void pci_save_dpc_state(struct pci_dev *dev) { }
 static inline void pci_restore_dpc_state(struct pci_dev *dev) { }
 static inline void pci_dpc_init(struct pci_dev *pdev) { }
 static inline bool pci_dpc_recovered(struct pci_dev *pdev) { return false; }
@@ -1089,25 +1087,21 @@ static inline int pci_resource_num_to_vf_bar(int resno)
 
 #ifdef CONFIG_PCIE_TPH
 void pci_restore_tph_state(struct pci_dev *dev);
-void pci_save_tph_state(struct pci_dev *dev);
 void pci_no_tph(void);
 void pci_tph_init(struct pci_dev *dev);
 #else
 static inline void pci_restore_tph_state(struct pci_dev *dev) { }
-static inline void pci_save_tph_state(struct pci_dev *dev) { }
 static inline void pci_no_tph(void) { }
 static inline void pci_tph_init(struct pci_dev *dev) { }
 #endif
 
 #ifdef CONFIG_PCIE_PTM
 void pci_ptm_init(struct pci_dev *dev);
-void pci_save_ptm_state(struct pci_dev *dev);
 void pci_restore_ptm_state(struct pci_dev *dev);
 void pci_suspend_ptm(struct pci_dev *dev);
 void pci_resume_ptm(struct pci_dev *dev);
 #else
 static inline void pci_ptm_init(struct pci_dev *dev) { }
-static inline void pci_save_ptm_state(struct pci_dev *dev) { }
 static inline void pci_restore_ptm_state(struct pci_dev *dev) { }
 static inline void pci_suspend_ptm(struct pci_dev *dev) { }
 static inline void pci_resume_ptm(struct pci_dev *dev) { }
@@ -1162,7 +1156,6 @@ bool pcie_wait_for_link(struct pci_dev *pdev, bool active);
 int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
-void pci_save_ltr_state(struct pci_dev *dev);
 void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
@@ -1373,7 +1366,6 @@ extern const struct attribute_group aer_attr_group;
 void pci_aer_clear_fatal_status(struct pci_dev *dev);
 int pci_aer_clear_status(struct pci_dev *dev);
 int pci_aer_raw_clear_status(struct pci_dev *dev);
-void pci_save_aer_state(struct pci_dev *dev);
 void pci_restore_aer_state(struct pci_dev *dev);
 #else
 static inline void pci_no_aer(void) { }
@@ -1382,7 +1374,6 @@ static inline void pci_aer_exit(struct pci_dev *d) { }
 static inline void pci_aer_clear_fatal_status(struct pci_dev *dev) { }
 static inline int pci_aer_clear_status(struct pci_dev *dev) { return -EINVAL; }
 static inline int pci_aer_raw_clear_status(struct pci_dev *dev) { return -EINVAL; }
-static inline void pci_save_aer_state(struct pci_dev *dev) { }
 static inline void pci_restore_aer_state(struct pci_dev *dev) { }
 #endif
 
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 3d088a3ca215..896a714338c5 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -353,7 +353,7 @@ int pci_aer_clear_status(struct pci_dev *dev)
 }
 
 /*
- * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * AER registers reserved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
  * only implemented by Root Ports and Root Complex Event Collectors (PCIe
  * r6.0, sec 7.8.4.9) and so must come last.
  */
@@ -373,18 +373,6 @@ static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
 	return ARRAY_SIZE(aer_saved_regs) - 1;
 }
 
-void pci_save_aer_state(struct pci_dev *dev)
-{
-	int aer = dev->aer_cap;
-	unsigned int i;
-
-	if (!aer)
-		return;
-
-	for (i = 0; i < aer_nr_saved_regs(dev); i++)
-		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
-}
-
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index db59a537eb8b..9a203f710a76 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -27,21 +27,6 @@
 
 #include "../pci.h"
 
-void pci_save_ltr_state(struct pci_dev *dev)
-{
-	int ltr;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!ltr)
-		return;
-
-	/* Some broken devices only support dword access to LTR */
-	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
-}
-
 void pci_reserve_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
@@ -80,8 +65,13 @@ void pci_reserve_aspm_l1ss_state(struct pci_dev *pdev)
 		return;
 
 	/* PCI_L1SS_CTL1 and PCI_L1SS_CTL2 are adjacent DWORDs */
-	pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
-				 2 * sizeof(u32));
+	if (pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
+				     2 * sizeof(u32)))
+		return;
+
+	/* See pci_saved_config_l1ss_saved_by_child() */
+	if (pcie_downstream_port(pdev))
+		pdev->saved_config.l1ss_saved_by_child = true;
 }
 
 void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
@@ -101,7 +91,7 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 
 	/*
 	 * Save L1 substate configuration. The ASPM L0s/L1 configuration
-	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_save_pcie_state().
+	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_saved_config_save_all().
 	 */
 	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
 	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 1cf683ef813d..a81d0a1951e8 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -43,15 +43,6 @@ static const char * const rp_pio_error_string[] = {
 	"Memory Request Completion Timeout",		 /* Bit Position 18 */
 };
 
-void pci_save_dpc_state(struct pci_dev *dev)
-{
-	if (!dev->dpc_cap ||
-	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
-		return;
-
-	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
-}
-
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
 	if (!dev->dpc_cap ||
diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index b932d0b40b04..be21d9bdb978 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -93,14 +93,6 @@ void pci_ptm_init(struct pci_dev *dev)
 		dev->ptm_requester = 1;
 }
 
-void pci_save_ptm_state(struct pci_dev *dev)
-{
-	if (!dev->ptm_cap)
-		return;
-
-	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
-}
-
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
 	if (!dev->ptm_cap)
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 0ee6f22f3d00..7071c3b86081 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -147,10 +147,11 @@ static u32 *pci_saved_config_lookup(struct pci_dev *dev, unsigned int off,
  * @off: offset of the register in configuration space
  * @len: size of the register in bytes
  *
- * Reserve room to save the register at @off, which may then be saved with
- * pci_saved_config_save_word() and friends. Must be called during device
- * setup, after pci_saved_config_init() and before the store is finalized.
- * The configuration space header is always saved, and cannot be reserved.
+ * Reserve room to save the register at @off, so that
+ * pci_saved_config_save_all() saves it in pci_save_state(). Must be called
+ * during device setup, after pci_saved_config_init() and before the store
+ * is finalized. The configuration space header is always saved, and cannot
+ * be reserved.
  *
  * Return: 0 on success, -ENOMEM if the store could not be allocated, or
  * another negative errno if the register cannot be saved.
@@ -196,6 +197,55 @@ int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
 	return 0;
 }
 
+/*
+ * A Downstream Port's L1SS Control registers are saved by the device below the
+ * port, along with its own, and pcie_config_aspm_link() saves them again
+ * through that device when it changes them. The port's own pci_save_state()
+ * must skip them to avoid racing with those updates.
+ */
+static bool pci_saved_config_l1ss_saved_by_child(struct pci_dev *dev,
+						 unsigned int dword)
+{
+	unsigned int off = dword * sizeof(u32);
+
+	if (!dev->saved_config.l1ss_saved_by_child)
+		return false;
+
+	return off == dev->l1ss + PCI_L1SS_CTL1 ||
+	       off == dev->l1ss + PCI_L1SS_CTL2;
+}
+
+/**
+ * pci_saved_config_save_all - save every reserved register
+ * @dev: the PCI device
+ *
+ * Read all of the configuration space DWORDs beyond the header that were
+ * reserved during device setup into the store. pci_save_state() saves the
+ * header itself. Values are stored in ascending offset order, matching the
+ * bitmap walk. A Downstream Port's L1SS Control registers are skipped.
+ */
+void pci_saved_config_save_all(struct pci_dev *dev)
+{
+	unsigned int nbits = pci_saved_config_nbits(dev);
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = PCI_STD_HEADER_DWORDS, i = 0;
+
+	if (!pci_saved_config_available(dev))
+		return;
+
+	for_each_set_bit_from(dword, cfg->dword_map, nbits) {
+		/* Every reserved DWORD has a slot, even if it is skipped */
+		u32 *ptr = &cfg->dword_val[i++];
+		u32 val;
+
+		if (pci_saved_config_l1ss_saved_by_child(dev, dword))
+			continue;
+
+		pci_read_config_dword(dev, dword * sizeof(u32), &val);
+		WRITE_ONCE(*ptr, val);
+	}
+}
+
 /**
  * pci_saved_config_save_dword - save a 32-bit register
  * @dev: the PCI device
diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 12b513b3a353..a4384ba3eeaf 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -459,28 +459,6 @@ void pci_restore_tph_state(struct pci_dev *pdev)
 	}
 }
 
-void pci_save_tph_state(struct pci_dev *pdev)
-{
-	int num_entries, i, offset;
-
-	if (!pdev->tph_cap)
-		return;
-
-	if (!pdev->tph_enabled)
-		return;
-
-	/* Save control register */
-	pci_saved_config_save_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
-
-	/* Save all ST entries in extended capability structure */
-	offset = PCI_TPH_BASE_SIZEOF;
-	num_entries = pcie_tph_get_st_table_size(pdev);
-	for (i = 0; i < num_entries; i++) {
-		pci_saved_config_save_word(pdev, pdev->tph_cap + offset);
-		offset += sizeof(u16);
-	}
-}
-
 void pci_no_tph(void)
 {
 	pci_tph_disabled = true;
diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index 2f671ac285f9..74e11f1156cd 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -19,12 +19,11 @@
 /* What to do with the registers of a VC capability */
 enum pci_vc_op {
 	PCI_VC_RESERVE,		/* Reserve room to save them */
-	PCI_VC_SAVE,		/* Copy them into the saved config store */
 	PCI_VC_RESTORE,		/* Write the saved values back */
 };
 
 /**
- * pci_vc_do_word - Reserve, save, or restore a word
+ * pci_vc_do_word - Reserve or restore a word
  * @dev: device
  * @pos: config space position
  * @op: what to do with it
@@ -36,9 +35,6 @@ static int pci_vc_do_word(struct pci_dev *dev, int pos, enum pci_vc_op op)
 	switch (op) {
 	case PCI_VC_RESERVE:
 		return pci_saved_config_reserve(dev, pos, sizeof(u16));
-	case PCI_VC_SAVE:
-		pci_saved_config_save_word(dev, pos);
-		break;
 	case PCI_VC_RESTORE:
 		if (!pci_saved_config_reserved(dev, pos))
 			return -ENOENT;
@@ -51,7 +47,7 @@ static int pci_vc_do_word(struct pci_dev *dev, int pos, enum pci_vc_op op)
 }
 
 /**
- * pci_vc_do_dwords - Reserve, save, or restore a series of dwords
+ * pci_vc_do_dwords - Reserve or restore a series of dwords
  * @dev: device
  * @pos: starting config space position
  * @dwords: number of dwords
@@ -70,18 +66,14 @@ static int pci_vc_do_dwords(struct pci_dev *dev, int pos, int dwords,
 	/*
 	 * The device supplies the table offsets and sizes, so what it reports
 	 * now may not match what was reserved during setup, e.g. if it is no
-	 * longer responding. Save or restore all of the table, or none of it.
+	 * longer responding. Restore all of the table or none of it.
 	 */
 	for (i = 0; i < dwords; i++)
 		if (!pci_saved_config_reserved(dev, pos + i * sizeof(u32)))
 			return -ENOENT;
 
-	for (i = 0; i < dwords; i++, pos += sizeof(u32)) {
-		if (op == PCI_VC_SAVE)
-			pci_saved_config_save_dword(dev, pos);
-		else
-			pci_saved_config_restore_dword(dev, pos);
-	}
+	for (i = 0; i < dwords; i++, pos += sizeof(u32))
+		pci_saved_config_restore_dword(dev, pos);
 
 	return 0;
 }
@@ -253,13 +245,13 @@ static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res)
 }
 
 /**
- * pci_vc_do_saved_config - Reserve, save, or restore VC state
+ * pci_vc_do_saved_config - Reserve or restore VC state
  * @dev: device
  * @pos: starting position of VC capability (VC/VC9/MFVC)
  * @op: what to do with the registers found along the way
  *
- * Walking Virtual Channel config space is complicated, so reserving, saving
- * and restoring it are all driven from one function to reduce code and
+ * Walking Virtual Channel config space is complicated, so reserving and
+ * restoring it are both driven from one function to reduce code and
  * guarantee that they agree on which registers are involved.
  *
  * Return: 0 on success, negative errno otherwise.
@@ -390,27 +382,6 @@ static const u16 vc_caps[] = {
 	PCI_EXT_CAP_ID_VC9,
 };
 
-/**
- * pci_save_vc_state - Save VC state to the saved config store
- * @dev: device
- *
- * For each type of VC capability, VC/VC9/MFVC, find the capability and
- * save it to the saved config store.
- */
-void pci_save_vc_state(struct pci_dev *dev)
-{
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vc_caps); i++) {
-		int pos = pci_find_ext_capability(dev, vc_caps[i]);
-
-		if (!pos)
-			continue;
-
-		pci_vc_do_saved_config(dev, pos, PCI_VC_SAVE);
-	}
-}
-
 /**
  * pci_restore_vc_state - Restore VC state from the saved config store
  * @dev: device
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 6140f52f19d9..7981118a6474 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -345,6 +345,9 @@ struct pci_vpd {
  *	       nothing may be reserved
  * @incomplete: set if the device described a register beyond the end of its
  *		configuration space, so a reservation was refused
+ * @l1ss_saved_by_child: set for a Downstream Port whose L1SS Control
+ *			 registers are reserved. The device below the port saves
+ *			 them, so pci_saved_config_save_all() skips them.
  * @dword_map: one bit per DWORD of configuration space, up to
  *	       pci_dev.cfg_size, set if that DWORD is saved. The bits for the
  *	       header are always set.
@@ -361,6 +364,7 @@ struct pci_saved_config {
 	bool		initialized;
 	bool		finalized;
 	bool		incomplete;
+	bool		l1ss_saved_by_child;
 	unsigned long	*dword_map;
 	u32		*dword_val;
 };
-- 
2.98.0.rc1.299.g237ac43ce3-goog

