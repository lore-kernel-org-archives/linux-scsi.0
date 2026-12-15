Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371660;
	b=w4e6To35mHa8IXHHfLumKYSfcTG8yoM53A3yurSvcAf2L+o5zClJp0TnoNu/mvl5Thu3
	 mfhGiWKhenZIo4W1trbwsbbBLCQQw2+tM/S/mRPUrnHiCbhdCtRAZfmXnwE3eQhIHicrB
	 wlHZndWx4TYGZuqTa9yuYO/7dqT+V6+QfOxPmeZQHXpo8YLr1Pw5jX0HbsBBt8vbsgqHf
	 ONZUP7AFu5CnaY+vXMNy14+c5KIx5qjcNmNua92YqkurIeIP8MHqAXePcgy+288ZTV6Ee
	 h0c9Lur3HJJUX8lV7GOKdcXvDXTIIefFGQuy09w/E3Ale4Lc3NLCG/KpEEXpjEg2L7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
	b=31LNEtwDKKpjRxPtKTA07hg3mjMtE8foRFvKIT7mLwvqxjvqSKsx/We5cOWyIZ4RIqmU
	 nDRZ2vpO9dNAmbnVK7PCajIYOKhz9LY1V53l2iw/GjOBfPS7tDrD4uCkhB1atrgCy+E4p
	 Ucp3DCMYldhexRADYlsvrIUsHNBj3w18o/QGE/p/ZZNTHkSqximV4MRXzIOrx3j8n6Lrg
	 zyBEiWtBRsc8qG4nrqK43nHj+/B8UEICCVFxq45yDix8wzi5H+z+fLEIrNcMBPQddpktn
	 H00wkzULXFkqSfggCVgujHK1al2SSwrMunRAWKi+Jvyd+0CpHEsE5jGjPaT7uxYlWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dx+XqB4t;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B0460A380E
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B0460A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dx+XqB4t
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71e04410623so945825eaf.3
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371659; x=1797976459; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=dx+XqB4tEmfWa/n2ajZFsn7oycoIBl3YJ7bIicH5H/Bm5YYE+fN0BxkICibBKY+2nY
         +A3B1w9z5kAwtmyX6DVzIC8oDfmeNz4Nw7J0y6AjDt88/xNEwhOVZii1nOnoujNMjGBM
         CDi5a8y8kRcs4qM3w5+CCct5iTcunXIAm5A3flGN8Txk/B/9VCF7UCNrr123h8Zh1w0N
         I/xlKUI2vHOkzvumjDKbwOD+3nBXI/ioPY+pgAze5rvjt2tuxFe0aHgkXE+W+wiN4gCP
         Qu9upNtknx8nVmicv2X55Z+hgFiajx8i66fqTEAvvxzx2GalOnl0LXc01bFzJc0JfIgj
         Moow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371659; x=1797976459;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=XN47wt43D1JWsM7WSkfcnEM1PGIyQlH1cnQYtZ+jXKTBCMITYN4kXoRG5qkeMfut5/
         VlsonGEoxIR93SP72LRUG3YbESfugpLm+VrMXqcviS/VcYBJBX70J1nfVMPfloz3tPk7
         yKx3/4GvfQDtdI0LpKeBR3KnqIIJIOj89XASgRG7leLgmZPFbTPvvxFeQjXL4O1i6GBt
         iVkUZuZ7GKEvPqNcNXyhFEKjdzWxBcvotxaazxXInDU8W9GSaNCsvm0GWbAEcfhZqQqc
         yyfV3/04MG3u/xHrn9l1iSlJMMYeNgSFRyqsvK9zMnEhOhsQJOIa/N8VNclc/ZtYQKzq
         qrCA==
X-Forwarded-Encrypted: i=1; AL+hErHn42RqUjmeIITEAa+fQI8nv3e2NGcwIMQxSJYa6rbJAJOmWaXx0FXnFwAOgU8iHw+YGE28ndc1inDi@vger.kernel.org
X-Gm-Message-State: AB4q+uFPxC+lfTGDS7rj68cwLe1HvvkBMmFWRrTtVmstCW50kopoZJAK
	ViOD9m+h1C6ShieD0xJDHkauz6KEWpEfM7frszmhMqzQhd+kdD4IkxY5WRnL1RuQW+GVx9zE+oX
	hh9tjYta9ZUClBw==
X-Received: from iocou32-n2.prod.google.com ([2002:a05:6602:c320:20b0:9e0:f302:3530])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4207:b0:71b:2e57:16ee with SMTP id 006d021491bc7-71f6d180e11mr404002eaf.64.1797371659346;
 Tue, 15 Dec 2026 13:54:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:55 +0000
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
Message-ID: <20261215215406.985352-10-dmatlack@google.com>
Subject: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config store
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

Save and restore the LTR maximum latency registers through the per-device
saved config store instead of a private pci_cap_saved_state buffer.

Reserve the DWORD by its configuration space offset during device setup,
in pci_reserve_ltr_state(), and keep accessing the registers a DWORD at
a time because some devices only support DWORD access to them.

No functional change intended, other than dropping the per-capability
error messages.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  8 +-------
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 28 +++++++++++++---------------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c8884ce2d2f6..555f6fb9ffb2 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3779,15 +3779,9 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
  */
 void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
-	int error;
-
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
-
-	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
-					    2 * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to allocate suspend buffer for LTR\n");
+	pci_reserve_ltr_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ad0ae5fd0f14..df3ff5ea6e7d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1163,6 +1163,7 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
 void pci_save_ltr_state(struct pci_dev *dev);
+void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ba096fb4d5a6..02185642b1fc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -30,8 +30,6 @@
 void pci_save_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	if (!pci_is_pcie(dev))
 		return;
@@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
 	if (!ltr)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state) {
-		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after resume\n");
+	/* Some broken devices only support dword access to LTR */
+	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
+}
+
+void pci_reserve_ltr_state(struct pci_dev *dev)
+{
+	int ltr;
+
+	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
+	if (!ltr)
 		return;
-	}
 
-	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
+	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
 }
 
 void pci_restore_ltr_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
 	int ltr;
-	u32 *cap;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
+	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
 }
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

