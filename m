Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371657;
	b=rFw/Q3PoD1Qpk/nkKJFYnCt6Eqjbu/Hq5oSUuO7XER78/QJRe8YdpOAdRNISrRCizqQd
	 suotvltaEv6c3aMP8WUjggDdwoMuyR55iyL5+uYiMxW2RhlW3tCUCt0T1yligLyejUeYS
	 lkYKhq41JvBjDMeJJsgeGeUe9gCLUWSbSjot3ZssIstyqaGDYIdcbx4e9Y9f0EaJhIMHp
	 f8g8n10xJ/jG5bsaCr8e/4DfbiuuLDW7payWbzFFmbCsBFdSShZNJhlYFZXCgrIfDZ3sf
	 g4DrL7Q4DvtVTpeXqG41+vP/9zfsXkCLQfMTmq7CfieOIjHs3XGtL7zjh4F+WUWZYIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
	b=yUm4rVXHjy1N+CgmwjSFONDyF4gZgujVHN7i/kO6o92bKdGWLQWpWtdcWuI3Ou0Ae99B
	 46fZoRSPmyWgy/Y6L2bvvCw3/6mQjhRRhbM2eJ5N7tNTaZRNd39d7b2KQHUcCPHmkPPHU
	 LHcIEpD05qmWqbpXG04A/dbw7ciW3Kq+rZ/IJj/D3iFUmyxQcsBkLHjtgVd8IFkx7zW07
	 PHhxtQmH5bVxc2B4od70HfhO+fbz53dJiWEnmmpvpjTtZ7lJon+6UKn5TjaWjUrtmQNLJ
	 n+6kXnMm5XXgprnrjxzlBv4R23FoJGlZSOGRdKln0OAQUfkJ/uZVw3OxZAlrqt0XpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UkznbsuH;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E9560A2607
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E9560A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UkznbsuH
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8656e65e28fso1012762a34.2
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371656; x=1797976456; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=UkznbsuHD4a0sThnNETi+zkwk+Sjn/2Uq9AyAZLSuMbjcX+PC4aHGB9Di9bQq0snqk
         A3NT1gsLMIEtAtxPeeJifPkOYoi7pLr/szhaTtooqRdnfY8IH3wqLeGs96maDiTcjsa8
         tjV4iRRA6QH1InqDF919NIOieKLfm3wgt2CounB43+dnGIw2rwsJbaPprrYjnM3ssNFg
         /RzS+w4oEP+QEYBWe4loKeSnR7z+e8gCUEeH73i23YCdraRlGadTBrm0Hhkn628Wgwm5
         5orFTTD00z20rNhs2EbwYBoJte513boV1Gd6o55v0+pOk+FCY+8TEthtdSd8TicOi+cM
         vd3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371656; x=1797976456;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=doz/5uFc+4oj78wR9Uo5Inp5quxHQLzU51c2ThYfog3HrKXvqrdfkTxds6+ZOGHPSX
         QRMdjpLSjGcl123xSqixKq2perFbM2gTY+2abLbHBsHfAhbNhlHE0M8OFd2RsGtzl7WH
         Q+qiURwZt1HXoJDZezipWxRcA8LbX68eBL6umWxPMZNNs8R1kv2gDd8TWX6rWiGzBAdV
         mdIJVdIOGGx/zlM5TSzryxYJa3SQQki9SNgyy3PKXzXD2hlQFiM6Wki7mn1KM5NWMCyI
         sy+zQbmXJj2AaqPLOCjBacC2Os6xCnjI0XlmvZ5TRzFkFCSKhBDjffRZ7/dWJkDl8Y0M
         2yvQ==
X-Forwarded-Encrypted: i=1; AL+hErEcXWWVyFO3A6GDHxt/mcVy0W7LKNIC8y3nAO9nplXTj0FGT0tCAQtlkjeky2rmHp5KKDecZE0K7uG+@vger.kernel.org
X-Gm-Message-State: AB4q+uHpH1GSsCIN8A/RtX3HAUH8vL0R5Vq0kh6k4W21uV4h5CIjVusD
	WFKutTW+dqn4pRR+qaEXF9RF1QK2jphxujPGt/JgFXwwRW/lhQaWOeRebsyxhpEKXVuIV1MFcuX
	UZoDT5CRiHXaRxg==
X-Received: from ilb12-n2.prod.google.com ([2002:a05:6e02:530c:20b0:520:6d86:da98])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1990:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-71ff43dc8d4mr85166eaf.48.1797371655990;
 Tue, 15 Dec 2026 13:54:15 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:52 +0000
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
Message-ID: <20261215215406.985352-7-dmatlack@google.com>
Subject: [PATCH v3 06/20] PCI: Lay out struct pci_saved_state by configuration
 space offset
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

Store a device's saved state as a bitmap of the configuration space DWORDs
that were saved plus their values, instead of a copy of the configuration
space header followed by a list of pci_cap_saved_data records.

The old layout is defined by the kernel that saved the state, which ties
the blob to that kernel, so VFIO cannot carry a device's saved state
across a Live Update. In the new layout, a value's position follows from
the offset of its register in the device's configuration space.

The saved config store already describes the header and every reserved
register the same way, so pci_store_saved_state() copies whatever
pci_saved_config_reserved() reports as saved, and pci_load_saved_state()
writes each value back with pci_saved_config_set_dword(). In
pci_load_saved_state(), keep refusing state that the device has nowhere
to put, the equivalent of the old check that the capability existed and
its record was the expected size, since state saved from a different
device or kernel may name an offset that this device did not reserve.

No capability uses the store yet, and the patches that follow move them
into it one at a time, so keep appending the records of the capabilities
that still have their own buffer after the saved DWORDs. The blob
therefore continues to describe all of a device's saved state at every
step; a later patch drops the records once there are none left.

The bitmap adds 128 bytes to the blob. For example, once every
capability has moved into the store, the blob for an endpoint with PCIe,
AER, LTR and L1SS state grows from 146 to 236 bytes.

struct pci_saved_state is opaque to everything outside drivers/pci, so no
caller needs to change.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 76 ++++++++++++++++++++++++++++++++++++++++-------
 drivers/pci/pci.h |  3 ++
 2 files changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 2b685df92a89..83a0e412b173 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2071,11 +2071,37 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ *
+ * Capabilities that have not moved to the saved config store yet keep their
+ * own buffer, and their records trail @dword_val until the last of those
+ * buffers goes away. Both areas vary in length and only one of them can be a
+ * flexible array member, so the records are reached with
+ * pci_saved_state_records() rather than declared here.
+ */
 struct pci_saved_state {
-	u32 config_space[16];
-	struct pci_cap_saved_data cap[];
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
+/*
+ * The records that follow the saved DWORDs, one per capability that still has
+ * its own save buffer, terminated by an empty record.
+ */
+static struct pci_cap_saved_data *
+pci_saved_state_records(struct pci_saved_state *state)
+{
+	unsigned int nr_dwords = bitmap_weight(state->dword_map,
+					       PCI_CFG_SPACE_EXP_DWORDS);
+
+	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
+}
+
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2085,16 +2111,27 @@ struct pci_saved_state {
  */
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
-	struct pci_saved_state *state;
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
+	struct pci_saved_state *state;
+	unsigned int dword, i = 0;
 	size_t size;
 
 	if (!dev->state_saved)
 		return NULL;
 
-	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
+	bitmap_zero(map, PCI_CFG_SPACE_EXP_DWORDS);
+	for (dword = 0; dword < PCI_CFG_SPACE_EXP_DWORDS; dword++) {
+		if (pci_saved_config_reserved(dev, dword * sizeof(u32)))
+			__set_bit(dword, map);
+	}
 
+	size = struct_size(state, dword_val,
+			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
+
+	/* Room for the buffers that are left, and for the terminator */
+	size += sizeof(struct pci_cap_saved_data);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
 
@@ -2102,16 +2139,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config.header,
-	       sizeof(state->config_space));
+	bitmap_copy(state->dword_map, map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
-	/* Empty cap_save terminates list */
+	/* Empty record terminates the list */
 
 	return state;
 }
@@ -2126,16 +2169,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
 
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config.header, state->config_space,
-	       sizeof(state->config_space));
+	for_each_set_bit(dword, state->dword_map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		/*
+		 * Refuse state that the device has nowhere to put, e.g.
+		 * because it was saved from a different device.
+		 */
+		if (!pci_saved_config_reserved(dev, off))
+			return -EINVAL;
+
+		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index b59464296827..000ac60b8dfe 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,9 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
 
+/* DWORDs of the largest configuration space a device can have */
+#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

