Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371673;
	b=BLOFWhcm9+XR25P4+HcoEizKd3wSPFl9G94PlqUame30En/BqoA0KBrjeUh0Uphf6V1w
	 va7eUoVfYxJF2yaZmhFUAT/Yt3o+aOzQd9gRKiJ9SnU4fcRnItRmQi4pn6Q7zy2+1jQjW
	 OYXhT9LINBybSpjUdSlCLFOlTJqbLwUUxU06+TCuVmDdsQVJR9blFXQTtB99JJet0+2kT
	 yJQiCExZ6wkeAMkgXRRUDZeu3KLP5+7OHvquZixcxbLO//h410Zot232Je8z4Wsh+74en
	 6HkMpgM+ppfk+0BEVuAXPU+LktDBHkZxJURyugRX59VIaqR7qMLIF9igHgs+hJ2qgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
	b=DmBs5uvr+bq5sSizt2TkeGqFTX8OCZLdudpKWam8VyiWT7hwOfPZcvKY0HB+HL6B5+wZ
	 iNJocz4buPOMwsa6vWq6oPDtpRLlV25wde0YPMA1spzc9KxzpaHydizJdozdPm/85t0h/
	 ng3q9LmqYA/H5dtgho+Vl0XtjNoU8RHVGTT9QSzASSszzh8R+jLhyBDefDxTSTKFu9Ra4
	 XGeyLnvgPxjQDXSot9cVpnROB5rNVbalaaSc+QWTP0ke8IUqoixExrbz1x5s9BKsbM0SV
	 bWfBc/gY7fGWtt5kXqFjXGMiobS12pNNH7xTPAWTaLVzKqdwe3onHwSBOgLeb3ohvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j+LlmfAv;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB80F606B571
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB80F606B571
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j+LlmfAv
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-702889d6f22so720282eaf.3
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371672; x=1797976472; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
        b=j+LlmfAvWsWUgAu7ZLHD+SgKWCqWCyJgIzZ2F7uVkDHcRmjEMIKCk48Sps0SaV+miI
         ja7KiZMkHaPZI0GLoJj8rYK7GhmZML+k6DNyYdOhZr79sOC+69nZw0fxfXbpO3/Zy73h
         0Roho7z/xmAmd3coeezu0ldK8VrmlAh/fU1AHVhlmlmWq6nOhnkKgZL3VG6LaackV8Fs
         jHhSvMjxblJzqo61AcJ/pCmdfVNEGy29aYjLVbw6TkawNd76Kxtgyi+1bQYEHmhHUQcL
         nmhPvgIeJhLzGXqDMlbJRxWLiZ/TLM0mwF3x3tvM/xck+u94dGPVos+yNkx5u3/JGb3S
         7n7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371672; x=1797976472;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
        b=jVqI1XrT/r+GKoBQ8GlM0pcg6bEXjpFui2bR7UvGEuAn9Yfy+gkEs1A5OdDjy2drK+
         Lf++a5dhrOhlV83BdI4+64G5EMuWQ/QrUfOdQW9QBoAH1Hcz3N3JiDB73eyzSjmSLXaI
         ooSH3suzSUQ+kMXqpsDKrutMJkUBtETRNfGCimAIAlGaaE0j68EmKlT5ms2jULEthV6D
         pUfZkB8V0ABRuycDat2A3rnHInVZSvu/15UkDYvgT8wv5zp98yc4xgZansSFVRvU/ILf
         1+UE14vMh/OLhJakr0gSgs2ifcvdDsbiVp9+tB/WXiGZA9ju9Mfdj3Tc7ofsULszKhxh
         gJIg==
X-Forwarded-Encrypted: i=1; AL+hErHKge3+R+K996Dk8fKuKNdNF29XLNpgYefwqgpOaq+mnSRjND3cZfm2DSxGxnkASNsBYIT1zl7zon2H@vger.kernel.org
X-Gm-Message-State: AB4q+uFqImfh5IvZgRN6LDvgtEb8jRKanyaAY03FSClP8xXR/PyaiZku
	xGAF/LcmAFHumBgkAxQWYehea19DIvv912TBKyo4leRGZa3JYlAdYrvJRO58wTNDAAX3bxbMpXS
	8gSSNRsav+PXVAQ==
X-Received: from iocqp1-n1.prod.google.com ([2002:a05:6602:a941:10b0:9c7:70d7:1521])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:ee0a:0:b0:6f9:91c9:4e5e with SMTP id 006d021491bc7-71ff41f29b7mr74170eaf.47.1797371671598;
 Tue, 15 Dec 2026 13:54:31 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:06 +0000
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
Message-ID: <20261215215406.985352-21-dmatlack@google.com>
Subject: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct pci_saved_state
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

Add pci_liveupdate_{preserve,unpreserve,retrieve,discard}_saved_state()
to carry a struct pci_saved_state across a Live Update in memory
preserved with Kexec HandOver (KHO).

pci_liveupdate_preserve_saved_state() copies the state into preserved
memory and returns its physical address, and
pci_liveupdate_unpreserve_saved_state() frees that memory if the device
ends up not being preserved. In the next kernel,
pci_liveupdate_retrieve_saved_state() rebuilds the state and frees the
memory; if it fails, it leaves the memory in place so that the caller
can try again. pci_liveupdate_discard_saved_state() frees the memory
without rebuilding the state.

Drivers that keep a device running across Live Update need to hand the
state they captured with pci_store_saved_state() to the next kernel,
since by the time the next kernel boots the device is no longer in that
state. VFIO, for example, captures it at first open and uses it to
restore the device when the last user closes it. Callers record only
the physical address in their own preserved state, so the layout of the
saved state stays private to the PCI core.

Define the layout as struct pci_saved_state_ser in
include/linux/kho/abi/pci.h: a bitmap with one bit per DWORD of
configuration space, followed by the saved DWORDs in ascending offset
order, mirroring struct pci_saved_state, so the format does not depend
on which registers a kernel saves. Move the definition of struct
pci_saved_state to drivers/pci/pci.h so that liveupdate.c can use it.

Drop saved values of capability registers that the next kernel does not
reserve, since pci_load_saved_state() would reject the whole state
because of them. This lets the PCI core stop saving a register without
breaking Live Update from older kernels. A register that the next kernel
reserves but the previous kernel did not save keeps its current saved
value in the next kernel.

Co-developed-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 Documentation/PCI/liveupdate.rst |   3 +
 drivers/pci/liveupdate.c         | 130 +++++++++++++++++++++++++++++++
 drivers/pci/pci.c                |  11 ---
 drivers/pci/pci.h                |  11 +++
 include/linux/kho/abi/pci.h      |  32 ++++++++
 include/linux/pci_liveupdate.h   |  28 +++++++
 6 files changed, 204 insertions(+), 11 deletions(-)

diff --git a/Documentation/PCI/liveupdate.rst b/Documentation/PCI/liveupdate.rst
index 96b1d7f5df3a..b6cd9621b3b3 100644
--- a/Documentation/PCI/liveupdate.rst
+++ b/Documentation/PCI/liveupdate.rst
@@ -25,6 +25,9 @@ Live Update ABI
 .. kernel-doc:: include/linux/kho/abi/pci.h
    :doc: PCI File-Lifecycle Bound (FLB) Live Update ABI
 
+.. kernel-doc:: include/linux/kho/abi/pci.h
+   :doc: PCI Saved State Live Update ABI
+
 .. kernel-doc:: include/linux/kho/abi/pci.h
    :internal:
 
diff --git a/drivers/pci/liveupdate.c b/drivers/pci/liveupdate.c
index 38b717d9da47..1387f780d479 100644
--- a/drivers/pci/liveupdate.c
+++ b/drivers/pci/liveupdate.c
@@ -1012,3 +1012,133 @@ void pci_liveupdate_unregister_flb(struct liveupdate_file_handler *fh)
 	liveupdate_unregister_flb(fh, &pci_liveupdate_flb);
 }
 EXPORT_SYMBOL_GPL(pci_liveupdate_unregister_flb);
+
+static_assert(PCI_SAVED_STATE_SER_DWORDS == PCI_CFG_SPACE_EXP_DWORDS);
+
+/**
+ * pci_liveupdate_preserve_saved_state() - Preserve a struct pci_saved_state
+ * @state: Saved state returned by pci_store_saved_state().
+ * @phys: Returns the physical address of the preserved state.
+ *
+ * Copy @state into memory preserved for the next kernel, laid out as struct
+ * pci_saved_state_ser. The caller records @phys in its own preserved state and
+ * passes it to pci_liveupdate_retrieve_saved_state() in the next kernel. If
+ * the device ends up not being preserved, the caller must unpreserve the state
+ * with pci_liveupdate_unpreserve_saved_state().
+ *
+ * Return: 0 on success, <0 on failure.
+ */
+int pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+					u64 *phys)
+{
+	struct pci_saved_state_ser *ser;
+	unsigned int nr_dwords;
+
+	if (!state)
+		return -EINVAL;
+
+	nr_dwords = bitmap_weight(state->dword_map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	ser = kho_alloc_preserve(struct_size(ser, dword_val, nr_dwords));
+	if (IS_ERR(ser))
+		return PTR_ERR(ser);
+
+	bitmap_to_arr64(ser->dword_map, state->dword_map,
+			PCI_CFG_SPACE_EXP_DWORDS);
+	memcpy(ser->dword_val, state->dword_val, nr_dwords * sizeof(u32));
+
+	*phys = virt_to_phys(ser);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_preserve_saved_state);
+
+/**
+ * pci_liveupdate_unpreserve_saved_state() - Unpreserve a struct pci_saved_state
+ * @phys: Physical address returned by pci_liveupdate_preserve_saved_state().
+ *
+ * Unpreserve and free the state, e.g. because the device will not be
+ * preserved after all.
+ */
+void pci_liveupdate_unpreserve_saved_state(u64 phys)
+{
+	kho_unpreserve_free(phys_to_virt(phys));
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_unpreserve_saved_state);
+
+static bool pci_saved_state_dword_reserved(struct pci_dev *dev,
+					   unsigned int dword)
+{
+	return pci_saved_config_reserved(dev, dword * sizeof(u32));
+}
+
+/**
+ * pci_liveupdate_retrieve_saved_state() - Retrieve a struct pci_saved_state
+ * @dev: The PCI device the state was saved from.
+ * @phys: Physical address that the previous kernel's
+ *        pci_liveupdate_preserve_saved_state() returned.
+ *
+ * Rebuild the struct pci_saved_state that the previous kernel preserved, for
+ * use with pci_load_saved_state(), and free the preserved memory. If this
+ * fails, the preserved memory is left in place so that the caller can try
+ * again. A caller that gives up instead must free it with
+ * pci_liveupdate_discard_saved_state().
+ *
+ * The saved configuration space header is always kept. Saved values of
+ * capability registers that this kernel does not reserve for @dev are
+ * dropped.
+ *
+ * Return: The saved state, to be freed with kfree(), or an ERR_PTR() on
+ * failure.
+ */
+struct pci_saved_state *pci_liveupdate_retrieve_saved_state(struct pci_dev *dev,
+							    u64 phys)
+{
+	struct pci_saved_state_ser *ser = phys_to_virt(phys);
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
+	unsigned int dword, nr_dwords = 0, i = 0, j = 0;
+	struct pci_saved_state *state;
+
+	bitmap_from_arr64(map, ser->dword_map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		if (pci_saved_state_dword_reserved(dev, dword))
+			nr_dwords++;
+	}
+
+	state = kzalloc(struct_size(state, dword_val, nr_dwords), GFP_KERNEL);
+	if (!state)
+		return ERR_PTR(-ENOMEM);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		u32 val = ser->dword_val[i++];
+
+		if (!pci_saved_state_dword_reserved(dev, dword))
+			continue;
+
+		__set_bit(dword, state->dword_map);
+		state->dword_val[j++] = val;
+	}
+
+	if (i != j)
+		pci_info(dev, "Dropped %u saved DWORDs this kernel does not reserve\n",
+			 i - j);
+
+	kho_restore_free(ser);
+	return state;
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_retrieve_saved_state);
+
+/**
+ * pci_liveupdate_discard_saved_state() - Discard a struct pci_saved_state
+ * @phys: Physical address that the previous kernel's
+ *        pci_liveupdate_preserve_saved_state() returned.
+ *
+ * Free the preserved memory in the next kernel without rebuilding the state.
+ * For use when the state will not be retrieved, or retrieving it failed and
+ * the caller gives up, e.g. from a liveupdate_file_ops .finish() callback.
+ */
+void pci_liveupdate_discard_saved_state(u64 phys)
+{
+	kho_restore_free(phys_to_virt(phys));
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_discard_saved_state);
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d42c232e4ab1..f48fe2ff4a19 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2047,17 +2047,6 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
-/**
- * struct pci_saved_state - a device's saved configuration space
- * @dword_map: one bit per DWORD of configuration space, set if that DWORD
- *	       was saved
- * @dword_val: saved values, in ascending configuration space offset order
- */
-struct pci_saved_state {
-	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
-	u32		dword_val[];
-};
-
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9d530f2c4645..f096507b9e8b 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -255,6 +255,17 @@ void pci_reserve_cap_state(struct pci_dev *dev);
 /* DWORDs of the largest configuration space a device can have */
 #define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ */
+struct pci_saved_state {
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+};
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
diff --git a/include/linux/kho/abi/pci.h b/include/linux/kho/abi/pci.h
index c2e3a5949f73..78053a6a6ac7 100644
--- a/include/linux/kho/abi/pci.h
+++ b/include/linux/kho/abi/pci.h
@@ -93,4 +93,36 @@ struct pci_ser {
 	u64 devices;
 } __packed;
 
+/**
+ * DOC: PCI Saved State Live Update ABI
+ *
+ * A driver that keeps a PCI device running across a Live Update can hand the
+ * state it captured with pci_store_saved_state() to the next kernel. The PCI
+ * core copies the state into memory preserved with KHO, laid out as struct
+ * pci_saved_state_ser, and returns the physical address of that memory, which
+ * the driver records in its own preserved state.
+ *
+ * Every saved value is identified only by the configuration space offset of
+ * the register it was read from. The layout therefore does not depend on which
+ * registers the kernel that saved them chose to save, and the next kernel can
+ * drop values for registers it does not reserve.
+ */
+
+/* Number of DWORDs in a PCI Express configuration space (4 KiB). */
+#define PCI_SAVED_STATE_SER_DWORDS 1024
+
+/**
+ * struct pci_saved_state_ser - Serialized struct pci_saved_state
+ *
+ * @dword_map: One bit per DWORD of configuration space. Bit N, i.e. bit
+ *             (N % 64) of @dword_map[N / 64], is set if the DWORD at
+ *             configuration space offset N * 4 was saved.
+ * @dword_val: The saved DWORDs, one per bit set in @dword_map, in ascending
+ *             configuration space offset order.
+ */
+struct pci_saved_state_ser {
+	u64 dword_map[PCI_SAVED_STATE_SER_DWORDS / 64];
+	u32 dword_val[];
+} __packed;
+
 #endif /* _LINUX_KHO_ABI_PCI_H */
diff --git a/include/linux/pci_liveupdate.h b/include/linux/pci_liveupdate.h
index bb79348769b7..76ff94a3050e 100644
--- a/include/linux/pci_liveupdate.h
+++ b/include/linux/pci_liveupdate.h
@@ -32,6 +32,7 @@ struct pci_liveupdate {
 };
 
 struct pci_dev;
+struct pci_saved_state;
 
 #ifdef CONFIG_PCI_LIVEUPDATE
 int pci_liveupdate_register_flb(struct liveupdate_file_handler *fh);
@@ -40,6 +41,12 @@ int pci_liveupdate_preserve(struct pci_dev *dev);
 void pci_liveupdate_unpreserve(struct pci_dev *dev);
 void pci_liveupdate_finish(struct pci_dev *dev);
 bool pci_liveupdate_is_incoming(struct pci_dev *dev);
+int pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+					u64 *phys);
+void pci_liveupdate_unpreserve_saved_state(u64 phys);
+struct pci_saved_state *pci_liveupdate_retrieve_saved_state(struct pci_dev *dev,
+							    u64 phys);
+void pci_liveupdate_discard_saved_state(u64 phys);
 #else
 static inline int pci_liveupdate_register_flb(struct liveupdate_file_handler *fh)
 {
@@ -67,6 +74,27 @@ static inline bool pci_liveupdate_is_incoming(struct pci_dev *dev)
 {
 	return false;
 }
+
+static inline int
+pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+				    u64 *phys)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void pci_liveupdate_unpreserve_saved_state(u64 phys)
+{
+}
+
+static inline struct pci_saved_state *
+pci_liveupdate_retrieve_saved_state(struct pci_dev *dev, u64 phys)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
+static inline void pci_liveupdate_discard_saved_state(u64 phys)
+{
+}
 #endif
 
 #endif /* LINUX_PCI_LIVEUPDATE_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

