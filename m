Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371668;
	b=cjFbQ9n9DwcvI5srNySU9jApapRvvQRuvfjTc6uu164hSNA5IthboJXl/6of/z0EO6cU
	 cUiNWm9PVHCXtljEsNr1IJff38lfmXB4oXaWQAPFPTVbxKD3e6i0ZI+SxMMVfaStASzfG
	 hwt7kLoMGcMnSlDeLX9VhLVDn4SwjdBE58b6Jcnd7XQ9hWweNBqS8i+BUlp7tiUu4FBcA
	 HABtig+DaeY1+rSgVLvXqVNSZjimGJ+WRgu7T3CLNyNDlYvVJBbkmDo3dVDSmUtRCKzGB
	 cR6j7PmuNlp/JjcIO7cmFUVU1gUeZVPTOhO4vcGjkMmTs+fK9WopKMbYlH3JL/18/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=odQUz1mKRGScPpzyaq20nB63JF4cRIEzSWlvF78dM4k=;
	b=mC2XVFy3aiTHIFsfgNGgCqwrKiw0aQH3NqY7+zU2GAHam41isYc7gl+c3NTKc+7IYVdF
	 1WffYf3MWAXSpRKF4379ObsqA2SdAZe6Dp4FkI7LgsEazThewt9fzPF0am7ihKiNZiapt
	 BMSw7xtXwwvTg1uSiS/B6JBJd4ZXGPb1Pu9uXXtP5e/GgU4MIuERvof5MH+Ick5ca1d3k
	 N1g+InRTbwQUa0PR0M6mkdG3BGK4Ff//EP6OqwZnSsqIhyZLmofGLvrqzsVbe/TVUzMgS
	 UjgVNXSe51K/ydI0zuXjiSj8MVLg3YHGQ00phhWlBlasALUGd/c2GXJLu/bQ1McEsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ7elTWe;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332B160A5BE3
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332B160A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ7elTWe
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8520e83f715so1371560a34.2
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371666; x=1797976466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odQUz1mKRGScPpzyaq20nB63JF4cRIEzSWlvF78dM4k=;
        b=ZQ7elTWeS53k217JTs+ouDfuLJnbEV5z7R9mgzT9VWi10mcImdFb+vo/1xeHCwpIyv
         YpEWfNL1b3l+l6lnA4HzsuhJU7QcYwBVqMNuhPXRwzH6ZlpSXF9NMM8zjHnKsNAloutK
         rL6NYDoIHgUxCTWjhkHa77qknHKDcYvAU1jF2wmwhfPZaH0xU2J26b8JU5FGQUntMJRj
         QKIKPXp8F/gdVrcTTaY5uW+EbyOB+/GHCW0HNbt4PvK1xtlj6mirsFz3LpIVKapHddDL
         kL0XHXwqwYSYuaSPvTnQrPQQASk1WrC+bKj58vbEuKMvBdktMIuW2mQFAMkqmh8BR447
         LXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371666; x=1797976466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odQUz1mKRGScPpzyaq20nB63JF4cRIEzSWlvF78dM4k=;
        b=qappXIkkTCeHf1VqYsEEvAAdrucm9r6Q9unFOMpcyIYlcKaXdGplf02zJjm/rmuf1H
         u6Pvy4O1hQ0r/jVRXV9BgnEo9tjICmAxwvNRLX86r9IVLw3wzZzeEDy+EJIN5HlJA/k4
         zudA3pBPQH/pnFBBQTtRQ+bf4cQP8hAmM6h7bbGG7c6gtxJqxQ6omErhIAMJABX8A1A1
         b2XRCS9UCeVFGNtLWunJAlqxbsRVvbCS5BE6sO4X5RS1v20yDTXRMXXcXTRbeVmJdRNr
         BUxAHh553HLODJ9QpU8keEgkH5t+ZTurcwEokkEsYCfQVn2qejyW/LDJzlAMtMlnMKQK
         AeCw==
X-Forwarded-Encrypted: i=1; AL+hErEPNsXQWhQqnJw4bbvn27s6vVkZ8nHIm6WG9L7cJJTzXi48234C8nAjYSRHdzOwGEwhGXNTMWSWOFmb@vger.kernel.org
X-Gm-Message-State: AB4q+uED7/D8+gbThNbjNWojTLhbKg3vjwHFNmYrHXAMsgNDdgJnTu6h
	WFLKTXPvJ/U/EwrZeX70kUsRUV4ot0erChaUhPXU0wmHnY9Spfllhqg8P2a8AswrlPjdN/20kQZ
	rhZeuEvn5R/DZtA==
X-Received: from jabeh26.prod.google.com ([2002:a05:6638:299a:b0:61f:f104:408])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr46666eaf.86.1797371666034;
 Tue, 15 Dec 2026 13:54:26 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:01 +0000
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
Message-ID: <20261215215406.985352-16-dmatlack@google.com>
Subject: [PATCH v3 15/20] PCI: Save ACS state in the saved config store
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

Save and restore the ACS Control register and the ACS Egress Control
Vector through the per-device saved config store instead of a private
pci_cap_saved_state buffer.

Rename pci_allocate_acs_save_buffer() to pci_reserve_acs_state(), to
match pci_save_acs_state() and pci_restore_acs_state().

Factor the test for whether a device has saved ACS state into
pci_acs_has_saved_state(), shared by pci_save_acs_state() and
pci_restore_acs_state(). pci_restore_acs_state() still configures ACS
from scratch with pci_enable_acs() when there is no saved state. Treat
the state as saved only if ACS Control was reserved: the reservation is
refused if the capability runs past the end of configuration space, not
only if the store could not be allocated.

Reserve the Egress Control Vector using the size the device reports in
its HwInit ACS Capability register during setup, as the save buffer was
sized before, and reserve it together with ACS Control, which it
directly follows, so that either both are saved or neither is. When
saving or restoring the vector, take its size from the saved copy of the
ACS Capability register, which shares a DWORD with ACS Control and so is
saved along with it, rather than from the save buffer's size. Limit that
size to the DWORDs that were reserved, since a device that was
surprise-removed reads as all ones when it is saved.

pci_liveupdate_adopt_acs() checked for the ACS save buffer to make sure
adopted controls would survive a later reset. Check that ACS Control is
reserved instead, and say "save state" rather than "save buffer" in its
panic message.

The message for a failure to allocate the ACS save buffer goes away. A
failure to allocate the store is reported once during device setup
instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/liveupdate.c |  17 +++---
 drivers/pci/pci.c        | 128 +++++++++++++++++++++------------------
 2 files changed, 77 insertions(+), 68 deletions(-)

diff --git a/drivers/pci/liveupdate.c b/drivers/pci/liveupdate.c
index d99d2eb4e2ad..38b717d9da47 100644
--- a/drivers/pci/liveupdate.c
+++ b/drivers/pci/liveupdate.c
@@ -879,8 +879,9 @@ EXPORT_SYMBOL_GPL(pci_liveupdate_finish);
  * pci_bus_add_device(), so they are reapplied by pci_restore_state() if the
  * device is subsequently reset.
  *
- * Panics if the device has an ACS capability but no ACS save buffer, since the
- * adopted controls would be lost on the first reset.
+ * Panics if the device has an ACS capability but its ACS Control register is
+ * not saved, e.g. because its saved config store could not be allocated, since
+ * the adopted controls would be lost on the first reset.
  *
  * Return: 0 if the ACS controls were adopted, or -EINVAL if the device was not
  * preserved.
@@ -907,14 +908,10 @@ int pci_liveupdate_adopt_acs(struct pci_dev *dev)
 	if (pci_need_dev_specific_enable_acs(dev))
 		pci_warn(dev, "Ignoring device-specific ACS quirk, adopting ACS controls from previous kernel\n");
 
-	/*
-	 * The adopted controls must be captured in the ACS save buffer so that
-	 * they are reapplied if the device is later reset. Without it, e.g.
-	 * because it could not be allocated, the first reset would silently
-	 * drop them.
-	 */
-	if (dev->acs_cap && !pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ACS))
-		panic("%s: No ACS save buffer for preserved device\n",
+	/* Without saved ACS state, a reset would drop the adopted controls */
+	if (dev->acs_cap &&
+	    !pci_saved_config_reserved(dev, dev->acs_cap + PCI_ACS_CTRL))
+		panic("%s: No ACS save state for preserved device\n",
 		      pci_name(dev));
 
 	return 0;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 718a971dbfb3..f1f204e04aac 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1024,51 +1024,75 @@ static void pci_std_enable_acs(struct pci_dev *dev, struct pci_acs *caps)
 }
 
 /*
- * Layout of the ACS save buffer. @ecv holds the ACS Egress Control Vector, if
- * implemented, and is sized by pci_allocate_acs_save_buffer().
+ * Return the number of DWORDs in the ACS Egress Control Vector described by
+ * the ACS Capability register @cap, or 0 if the device does not implement P2P
+ * Egress Control. The Egress Control Vector Size (PCI_ACS_EGRESS_BITS) is the
+ * upper byte of the ACS Capability register.
  */
-struct pci_acs_saved_state {
-	u16 ctrl;
-	u32 ecv[];
-};
-
-/*
- * Return the number of DWORDs in the ACS Egress Control Vector, or 0 if the
- * device does not implement P2P Egress Control. The Egress Control Vector
- * Size is HwInit, so it is read directly from the ACS Capability register.
- */
-static unsigned int pci_acs_ecv_dwords(struct pci_dev *dev, int pos)
+static unsigned int pci_acs_ecv_dwords(u16 cap)
 {
 	unsigned int bits;
-	u16 cap;
-	u8 size;
 
-	pci_read_config_word(dev, pos + PCI_ACS_CAP, &cap);
 	if (!(cap & PCI_ACS_EC))
 		return 0;
 
 	/* An Egress Control Vector Size of 0 means 256 bits */
-	pci_read_config_byte(dev, pos + PCI_ACS_EGRESS_BITS, &size);
-	bits = size ?: 256;
+	bits = (cap >> 8) ?: 256;
 
 	return DIV_ROUND_UP(bits, 32);
 }
 
 /*
- * Return the number of Egress Control Vector DWORDs held in @save_state, as
- * sized by pci_allocate_acs_save_buffer().
+ * Return the number of DWORDs in the saved ACS Egress Control Vector. The ACS
+ * Capability register shares a DWORD with the ACS Control register, so it is
+ * saved along with it.
+ *
+ * The saved ACS Capability register can describe a larger vector than was
+ * reserved, e.g. if the device was surprise-removed and read as all ones when
+ * it was saved, so stop at the first DWORD that is not reserved.
  */
-static unsigned int
-pci_acs_saved_ecv_dwords(struct pci_cap_saved_state *save_state)
+static unsigned int pci_acs_saved_ecv_dwords(struct pci_dev *dev)
 {
-	return (save_state->cap.size -
-		offsetof(struct pci_acs_saved_state, ecv)) / sizeof(u32);
+	u16 cap = pci_saved_config_get_word(dev, dev->acs_cap + PCI_ACS_CAP);
+	unsigned int pos = dev->acs_cap + PCI_ACS_EGRESS_CTL_V;
+	unsigned int dwords = pci_acs_ecv_dwords(cap);
+	unsigned int i;
+
+	for (i = 0; i < dwords; i++) {
+		if (!pci_saved_config_reserved(dev, pos + i * sizeof(u32)))
+			break;
+	}
+
+	return i;
 }
 
-static void pci_allocate_acs_save_buffer(struct pci_dev *dev)
+/*
+ * Return true if the ACS Control register and Egress Control Vector are saved
+ * and restored, false if ACS has to be configured from scratch on restore.
+ */
+static bool pci_acs_has_saved_state(struct pci_dev *dev)
 {
-	size_t size;
+	if (!dev->acs_cap)
+		return false;
+
+	/* See pci_reserve_acs_state() */
+	if (pci_need_dev_specific_enable_acs(dev) &&
+	    !pci_liveupdate_was_incoming(dev))
+		return false;
+
+	/*
+	 * The reservation fails if the store could not be allocated, or if the
+	 * capability runs past the end of configuration space. Configure ACS
+	 * from scratch then, rather than leave it disabled.
+	 */
+	return pci_saved_config_reserved(dev, dev->acs_cap + PCI_ACS_CTRL);
+}
+
+static void pci_reserve_acs_state(struct pci_dev *dev)
+{
+	unsigned int dwords;
 	int pos;
+	u16 cap;
 
 	/*
 	 * Devices that rely on device-specific quirks to enable an ACS
@@ -1091,10 +1115,16 @@ static void pci_allocate_acs_save_buffer(struct pci_dev *dev)
 	if (!pos)
 		return;
 
-	size = struct_size_t(struct pci_acs_saved_state, ecv,
-			     pci_acs_ecv_dwords(dev, pos));
-	if (pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ACS, size))
-		pci_err(dev, "unable to allocate suspend buffer for ACS\n");
+	pci_read_config_word(dev, pos + PCI_ACS_CAP, &cap);
+	dwords = pci_acs_ecv_dwords(cap);
+
+	/*
+	 * The Egress Control Vector directly follows ACS Control. Reserve both
+	 * at once, so that either both are saved or neither is, and
+	 * pci_acs_has_saved_state() need only check ACS Control.
+	 */
+	pci_saved_config_reserve(dev, pos + PCI_ACS_CTRL,
+				 sizeof(u16) + dwords * sizeof(u32));
 }
 
 /**
@@ -1106,27 +1136,18 @@ static void pci_allocate_acs_save_buffer(struct pci_dev *dev)
  */
 static void pci_save_acs_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	struct pci_acs_saved_state *acs;
 	unsigned int i, dwords;
 	int ecv_pos;
 
-	if (!dev->acs_cap)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ACS);
-	if (!save_state)
+	if (!pci_acs_has_saved_state(dev))
 		return;
 
-	acs = (struct pci_acs_saved_state *)save_state->cap.data;
-
-	pci_read_config_word(dev, dev->acs_cap + PCI_ACS_CTRL, &acs->ctrl);
+	pci_saved_config_save_word(dev, dev->acs_cap + PCI_ACS_CTRL);
 
 	ecv_pos = dev->acs_cap + PCI_ACS_EGRESS_CTL_V;
-	dwords = pci_acs_saved_ecv_dwords(save_state);
+	dwords = pci_acs_saved_ecv_dwords(dev);
 	for (i = 0; i < dwords; i++)
-		pci_read_config_dword(dev, ecv_pos + i * sizeof(u32),
-				      &acs->ecv[i]);
+		pci_saved_config_save_dword(dev, ecv_pos + i * sizeof(u32));
 }
 
 /**
@@ -1136,38 +1157,30 @@ static void pci_save_acs_state(struct pci_dev *dev)
  */
 static void pci_restore_acs_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state = NULL;
-	struct pci_acs_saved_state *acs;
 	unsigned int i, dwords;
 	int ecv_pos;
 
-	if (dev->acs_cap)
-		save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ACS);
-
 	/*
 	 * Configure ACS from scratch for devices that have no saved ACS state,
 	 * e.g. devices that rely on device-specific quirks to enable an ACS
-	 * equivalent (see pci_allocate_acs_save_buffer()).
+	 * equivalent (see pci_reserve_acs_state()).
 	 */
-	if (!save_state) {
+	if (!pci_acs_has_saved_state(dev)) {
 		pci_enable_acs(dev);
 		return;
 	}
 
-	acs = (struct pci_acs_saved_state *)save_state->cap.data;
-
 	/*
 	 * Restore the Egress Control Vector before the ACS Control register.
 	 * The vector resets to zero, so enabling P2P Egress Control first
 	 * would briefly apply the reset vector instead of the saved one.
 	 */
 	ecv_pos = dev->acs_cap + PCI_ACS_EGRESS_CTL_V;
-	dwords = pci_acs_saved_ecv_dwords(save_state);
+	dwords = pci_acs_saved_ecv_dwords(dev);
 	for (i = 0; i < dwords; i++)
-		pci_write_config_dword(dev, ecv_pos + i * sizeof(u32),
-				       acs->ecv[i]);
+		pci_saved_config_restore_dword(dev, ecv_pos + i * sizeof(u32));
 
-	pci_write_config_word(dev, dev->acs_cap + PCI_ACS_CTRL, acs->ctrl);
+	pci_saved_config_restore_word(dev, dev->acs_cap + PCI_ACS_CTRL);
 }
 
 /**
@@ -3783,8 +3796,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	pci_reserve_pcix_state(dev);
 	pci_reserve_ltr_state(dev);
 	pci_reserve_aspm_l1ss_state(dev);
-
-	pci_allocate_acs_save_buffer(dev);
+	pci_reserve_acs_state(dev);
 	pci_allocate_vc_save_buffers(dev);
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

