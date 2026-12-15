Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371662;
	b=2IUGaV3BOBRAPniNQJsJMQyhta7ezal612326X0BP5JcI1aOWecS6pi3/wF/XLbLdX+a
	 Bd+HAZHPphsuaZI+bXea9PWMill/UzgYhp1SzEFIApiHLjulHlCWHWUFBe2prP8dNu74q
	 wdFh9wgGSwBwLIPE63mjHjcrGem4LwLsyAHIh//eMXAmo/d426nPmJWrbL/zc3hCapGRs
	 tLnjJwoY3cBUws3zPAmFaLvo+0F1ZLQqz0e+2/GtNZFUF5r2+2JgCbX48m2nv8yM166rk
	 OUUskFdKo24mRja9Zg4DH3/uOsPP6q3YXECeSj02YEUE2sxUHk9YeIYQLBEr8u6k4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
	b=f50TnonfM4uzlZPkv6sa3bVpPalKSUFhw3HIja4eGN4+ojjz4o7BSzoJP0uNwUcH6fmb
	 UrZZekexy2UCE1n3q/8KU79DCGEqz80JxLSkwxs7w7sT2ku1ktjft8elHeDSTvGvoJZJp
	 O+5ZqMK/E0JQavW7kugJJlZud4IvXTAZZrhIGapdbGUBYprTCJZODJ8OWBqJw5Wth0ozw
	 pJ+D7QS1YZIzhh0vcijBcdLAxLamiDGI82nUYAiiD+GHQJpGsi6MHBHHYHqtRmk+emfsb
	 RLgAkZqYJcQZjau+63F/RD869iFKHFjwUlbc/AYz6r6L04RiSZey7kbo+bZakUZvyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=alrbCSgu;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AF260A263E
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AF260A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=alrbCSgu
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfacfe8b8so1578439eaf.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371661; x=1797976461; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=alrbCSguiCYZQyVLMaIyiY/ghe9oFpMBwUZ9idPWOJYBZ73BeEZQVSvE48KajcSJpU
         huAlUXE0kDIyPnZPQH/A1fjIq4Kpbw3yeyUcaO6jKQwYLmKklsT3LPXryYiDy5xbSkRH
         zNZjJIictpJ5BN5MMtrKe3W1FtDuA3RQD8YtdJHPdRhsoFkIgqnwPCY6AS6nSHzSW3Rp
         TPIlAhpKCClDGNlCigWnbxB0kP8/8VCnPMa59KIVSLAsavjoBLqdzrtvScxzeqE7hCDf
         LJiUDfIPm/ZoEORTWaHH987B9/JaQHpefDSD6vBiyydeP4BzsCY/eSdwaTHyONS57kDH
         1xGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371661; x=1797976461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=lGnBzCBYuSNbxFGNOZvRYuO6wqNnwHGRgF6S39QjXjAufUQldVDh6r31ZwJBPaqUUl
         ZiwklcimJ6PVHNniAQEuLsllElH7Sgb5r06RJeupgH6SyPDttEMBvhnkKgMFKrKh6n4I
         jub6+UnsSt5gCsyWA0Qb0ga0huFr2OvqLv205g3zE27fuERw7CZd40V41/F+eUY4KMil
         idyxaJyQEWOuLUtKvY3CQNXW29zhFSruQHay+2dexW2xax1zdh9bxRWnl0wIebGyH5hk
         G2ZdCFRUZnv5sJg9wWRPMxoatm7yg2pcHkbNU3w+WB3QbLa2vAbctDwEkf0P9JSnhtsY
         zuXA==
X-Forwarded-Encrypted: i=1; AL+hErHJD3h7B3cQzl3GbcQMHrrSOoBw2yPX+52hAmvDTCBUyaLu+h0VTgViiAQ7qOsNcr2njIzskXVgX2oB@vger.kernel.org
X-Gm-Message-State: AB4q+uFTe3s3At4HwwPmYgor665iUdGX3GR1Aj/wpEDGTJB3ObFucNz+
	UL4NWlq+aW/J0qAEFfdMfctlZEimTdpsekr2L7JE1jAK8DAJpQnyCXfu4JM0K2BDpJop1CDaN4o
	2MaQ82lL/ES/40A==
X-Received: from jabci14.prod.google.com ([2002:a05:6638:3d8e:b0:61c:f132:938b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dc6:b0:71b:7b35:562e with SMTP id 006d021491bc7-71fe3d50fc9mr105678eaf.8.1797371660507;
 Tue, 15 Dec 2026 13:54:20 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:56 +0000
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
Message-ID: <20261215215406.985352-11-dmatlack@google.com>
Subject: [PATCH v3 10/20] PCI/ASPM: Save L1SS state in the saved config store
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

Save and restore the L1 PM Substates control registers through the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

pci_restore_aspm_l1ss_state() needs both the Upstream and Downstream
Port's saved L1SS configuration, and had to fetch two buffers and decode
each by index. Read the saved values by configuration space offset
instead, which names the register at every use. Skip the restore unless
both devices' L1SS registers are reserved, as it was skipped before if
either buffer was missing.

Reserve PCI_L1SS_CTL1 and PCI_L1SS_CTL2 with a single request in
pci_reserve_aspm_l1ss_state(), since they are adjacent DWORDs. Skip the
reservation when the device has no L1SS capability, which
pci_add_ext_cap_save_buffer() did implicitly.

pci_configure_aspm_l1ss() allocated the buffer, but it runs from
pci_configure_device(), before pci_init_capabilities() initializes the
saved config store. Keep finding the capability there, and reserve the
registers from pci_allocate_cap_save_buffers() with the other
capabilities.

No functional change intended, other than dropping the per-capability
error message.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  1 +
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 61 ++++++++++++++++++-----------------------
 3 files changed, 29 insertions(+), 34 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 555f6fb9ffb2..718a971dbfb3 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3782,6 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
 	pci_reserve_ltr_state(dev);
+	pci_reserve_aspm_l1ss_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index df3ff5ea6e7d..579f32a86e98 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1166,6 +1166,7 @@ void pci_save_ltr_state(struct pci_dev *dev);
 void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
+void pci_reserve_aspm_l1ss_state(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
 void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 02185642b1fc..db59a537eb8b 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -67,22 +67,26 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
 {
-	int rc;
-
 	pdev->l1ss = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_L1SS);
+}
 
-	rc = pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_L1SS,
-					 2 * sizeof(u32));
-	if (rc)
-		pci_err(pdev, "unable to allocate ASPM L1SS save buffer (%pe)\n",
-			ERR_PTR(rc));
+/*
+ * Called from pci_init_capabilities(), not pci_configure_aspm_l1ss(), which
+ * runs before the saved config store is initialized.
+ */
+void pci_reserve_aspm_l1ss_state(struct pci_dev *pdev)
+{
+	if (!pdev->l1ss)
+		return;
+
+	/* PCI_L1SS_CTL1 and PCI_L1SS_CTL2 are adjacent DWORDs */
+	pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
+				 2 * sizeof(u32));
 }
 
 void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 {
 	struct pci_dev *parent = pdev->bus->self;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	/*
 	 * If this is a Downstream Port, we never restore the L1SS state
@@ -99,32 +103,21 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 	 * Save L1 substate configuration. The ASPM L0s/L1 configuration
 	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_save_pcie_state().
 	 */
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
 
 	/*
 	 * Save parent's L1 substate configuration so we have it for
 	 * pci_restore_aspm_l1ss_state(pdev) to restore.
 	 */
-	save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL1);
 }
 
 void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *pl_save_state, *cl_save_state;
 	struct pci_dev *parent = pdev->bus->self;
-	u32 *cap, pl_ctl1, pl_ctl2, pl_l1_2_enable;
+	u32 pl_ctl1, pl_ctl2, pl_l1_2_enable;
 	u32 cl_ctl1, cl_ctl2, cl_l1_2_enable;
 	u16 clnkctl, plnkctl;
 
@@ -139,17 +132,17 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 	if (!pdev->l1ss || !parent->l1ss)
 		return;
 
-	cl_save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	pl_save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!cl_save_state || !pl_save_state)
+	/* CTL1 and CTL2 are reserved together */
+	if (!pci_saved_config_reserved(pdev, pdev->l1ss + PCI_L1SS_CTL1) ||
+	    !pci_saved_config_reserved(parent, parent->l1ss + PCI_L1SS_CTL1))
 		return;
 
-	cap = &cl_save_state->cap.data[0];
-	cl_ctl2 = *cap++;
-	cl_ctl1 = *cap;
-	cap = &pl_save_state->cap.data[0];
-	pl_ctl2 = *cap++;
-	pl_ctl1 = *cap;
+	cl_ctl1 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
+	cl_ctl2 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pl_ctl1 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL1);
+	pl_ctl2 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL2);
 
 	/* Make sure L0s/L1 are disabled before updating L1SS config */
 	pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &clnkctl);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

