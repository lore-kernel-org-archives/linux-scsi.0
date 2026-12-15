Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371672;
	b=Fwi7B8cg9J1cO5Fz16Fn/fZ1kdCOkmwI91rINhMjHb/1E+snHr0ABvHwLpbQ/2TWVOWL
	 GUlnhdmkTLx05Sg1SKGrLxQnL5titr6pGTx210U7ghEGGj9iV3EXgJNbm8B1XMo6zsC1j
	 8IvThX3GmzYU0mNuRkNTpJXPnSEEaewiITxL0w1tbOTz96NqusRA21611pH1qP+vVwA90
	 ZZ5Cn8kQ4ZHdsiI4y11WbSALzlKXJh2uoaW/B6R0ei6Sboh3OSYXFMeMPBr8Hqn9pLjxX
	 DO2EFErkxkVsFKV3CWodrsGe9uXrT1s1xKB0t1+KI6in3S73JKLlAXiGfcBsz2dozvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
	b=c9KYHNLRHY+mJEVpF7+Rq/mi005mclOpjMnEUfsOfTG/ac67h5OEPNn99pgdOb31ME3L
	 I87Ahe0ko62BA2M4fxJMeehoaBZ4FhD8To9yq/LWZJUmQI6LXWYC+ugXzyer5WidYeUzn
	 nhSgsdQT3BeOjjGm6oU/RofUflQv1f5hdejfH9pBtJaFNElpkNOTXR/ksEjX+HgQizg2I
	 Nn3/e6VDUz5a8QGvlalWw5wT2hyMoHU7zNxPmRL1m6nET4aveUoPNR3zvwvl5tUJO+JaS
	 q1K8UGupJvFv6OplHrLtHWvFa9xrnMoC+W+FgnU2TLcyMbkrQFYBu35ynD0U7faM5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ4lX9Ui;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE20606B557
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE20606B557
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ4lX9Ui
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8644f29f2d5so1273175a34.0
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371671; x=1797976471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=TJ4lX9Uivd2DSfQYGWDRPEnUGhPfgpcEKaSS+9QB8IOfLSpRMYmsA53VUMNpsi4nfb
         jbGvU8F+RtSYk6UpNgTKNFyfoWz2BDjqUWI57OVwMzzOimMC75hUjDVye7RcV674oq6N
         Fe5yTPGFW9VdYcatO3/7ENRLv2571B9AcgnR3DHvFRaaJwXG2tAAlYivOGFQWgdAVq7u
         /Mg117DJksT3LiSlF/yP9zn43m58wPESRSmk7hb83SEybqZXGDPyuL7C0ZUxVCYJRDP2
         wiOvayahONpd/Opjig6qNuUh4d1JuM6OsbT651bw8lErTnaTuw9tjHcInIaw4C0O27jh
         Kw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371671; x=1797976471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=k+h40PiboGF1AHUpZBUNvR1lm0gPDUOclxHJhS+/rXTIWwuoSAtP6+7iOR9EUL38km
         uFIo/DIBEMeJ4gSiu8Kh5b3/RAklrSQbA0vhatfih7+rP0QCQL8qyGxITi0o2/RS6mrM
         MzpdlzbnSuJAINmM2tEUOGkXk0sN8sCi1rDLPv4AyURp+PUON2UpRrTZs8TEqF1Im0JR
         uDgDFnsG8KinOw8bAmZjw8F9wYbPZzCruvYsijpgH0M2KJ8dZr3fqwyWDPpWM0y39ky/
         fTZap4miexIa7S6PUvdlZCrLWiB7TnV6Vj8c2WndEm933nFybU8NII4G9/6xEi86nO+D
         2cIg==
X-Forwarded-Encrypted: i=1; AL+hErEX+ALjGuGeGCbOh+CAW38pxWW9A/zwieVuSwldBylBROqqtf6Yb5cMAUMSGPetW8g/DSf2t1PCVKrA@vger.kernel.org
X-Gm-Message-State: AB4q+uGYJHsYetzOLlY8dBdquVUqWHaTANAn6H9asbbrFhygWvFZc/af
	PZ9ZA2G3z0HFSp+aBJhOcx8r7d5LA9Dl73ndn8/mWmon6nEfsX1qq0kyWA7WeYZcRfZor+/jmLr
	pJu+7s7FrWszVmw==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71b:817f:63cd with SMTP id 006d021491bc7-71ff1f2dde1mr63854eaf.56.1797371670467;
 Tue, 15 Dec 2026 13:54:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:05 +0000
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
Message-ID: <20261215215406.985352-20-dmatlack@google.com>
Subject: [PATCH v3 19/20] PCI: Remove the per-capability save buffers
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

Delete struct pci_cap_saved_state, struct pci_cap_saved_data,
pci_dev.saved_cap_space and the helpers that managed them. Every capability
now saves its registers in the offset-indexed saved config store, so
nothing is left to find, allocate or free.

Drop pci_free_cap_save_buffers() from pci_release_capabilities();
pci_saved_config_release() already frees what the store allocated.

pci_store_saved_state() and pci_load_saved_state() no longer have to append
and consume the records of the capabilities that still had a buffer, so the
blob they exchange is now just the saved DWORDs.

struct pci_dev shrinks by 8 bytes on x86_64 (2504 to 2496).

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c   | 131 --------------------------------------------
 drivers/pci/pci.h   |  19 -------
 drivers/pci/probe.c |   1 -
 include/linux/pci.h |   1 -
 4 files changed, 152 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 5569aec9bd32..d42c232e4ab1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1848,28 +1848,6 @@ static const u16 pcie_saved_regs[] = {
 	PCI_EXP_SLTCTL2,
 };
 
-static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
-						       u16 cap, bool extended)
-{
-	struct pci_cap_saved_state *tmp;
-
-	hlist_for_each_entry(tmp, &pci_dev->saved_cap_space, next) {
-		if (tmp->cap.cap_extended == extended && tmp->cap.cap_nr == cap)
-			return tmp;
-	}
-	return NULL;
-}
-
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap)
-{
-	return _pci_find_saved_cap(dev, cap, false);
-}
-
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
-{
-	return _pci_find_saved_cap(dev, cap, true);
-}
-
 static void pci_reserve_pcie_state(struct pci_dev *dev)
 {
 	unsigned int i;
@@ -2074,32 +2052,12 @@ EXPORT_SYMBOL(pci_restore_state);
  * @dword_map: one bit per DWORD of configuration space, set if that DWORD
  *	       was saved
  * @dword_val: saved values, in ascending configuration space offset order
- *
- * Capabilities that have not moved to the saved config store yet keep their
- * own buffer, and their records trail @dword_val until the last of those
- * buffers goes away. Both areas vary in length and only one of them can be a
- * flexible array member, so the records are reached with
- * pci_saved_state_records() rather than declared here.
  */
 struct pci_saved_state {
 	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
 	u32		dword_val[];
-	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
-/*
- * The records that follow the saved DWORDs, one per capability that still has
- * its own save buffer, terminated by an empty record.
- */
-static struct pci_cap_saved_data *
-pci_saved_state_records(struct pci_saved_state *state)
-{
-	unsigned int nr_dwords = bitmap_weight(state->dword_map,
-					       PCI_CFG_SPACE_EXP_DWORDS);
-
-	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
-}
-
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2110,8 +2068,6 @@ pci_saved_state_records(struct pci_saved_state *state)
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
 	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
-	struct pci_cap_saved_state *tmp;
-	struct pci_cap_saved_data *cap;
 	struct pci_saved_state *state;
 	unsigned int dword, i = 0;
 	size_t size;
@@ -2128,11 +2084,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	size = struct_size(state, dword_val,
 			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
 
-	/* Room for the buffers that are left, and for the terminator */
-	size += sizeof(struct pci_cap_saved_data);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
-		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
 	state = kzalloc(size, GFP_KERNEL);
 	if (!state)
 		return NULL;
@@ -2145,15 +2096,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
 	}
 
-	cap = pci_saved_state_records(state);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
-		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
-		memcpy(cap, &tmp->cap, len);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
-	}
-	/* Empty record terminates the list */
-
 	return state;
 }
 EXPORT_SYMBOL_GPL(pci_store_saved_state);
@@ -2166,7 +2108,6 @@ EXPORT_SYMBOL_GPL(pci_store_saved_state);
 int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
-	struct pci_cap_saved_data *cap;
 	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
@@ -2187,19 +2128,6 @@ int pci_load_saved_state(struct pci_dev *dev,
 		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
 	}
 
-	cap = pci_saved_state_records(state);
-	while (cap->size) {
-		struct pci_cap_saved_state *tmp;
-
-		tmp = _pci_find_saved_cap(dev, cap->cap_nr, cap->cap_extended);
-		if (!tmp || tmp->cap.size != cap->size)
-			return -EINVAL;
-
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap +
-		       sizeof(struct pci_cap_saved_data) + cap->size);
-	}
-
 	dev->state_saved = true;
 	return 0;
 }
@@ -3707,56 +3635,6 @@ void pci_ea_init(struct pci_dev *dev)
 		offset = pci_ea_read(dev, offset);
 }
 
-static void pci_add_saved_cap(struct pci_dev *pci_dev,
-	struct pci_cap_saved_state *new_cap)
-{
-	hlist_add_head(&new_cap->next, &pci_dev->saved_cap_space);
-}
-
-/**
- * _pci_add_cap_save_buffer - allocate buffer for saving given
- *			      capability registers
- * @dev: the PCI device
- * @cap: the capability to allocate the buffer for
- * @extended: Standard or Extended capability ID
- * @size: requested size of the buffer
- */
-static int _pci_add_cap_save_buffer(struct pci_dev *dev, u16 cap,
-				    bool extended, unsigned int size)
-{
-	int pos;
-	struct pci_cap_saved_state *save_state;
-
-	if (extended)
-		pos = pci_find_ext_capability(dev, cap);
-	else
-		pos = pci_find_capability(dev, cap);
-
-	if (!pos)
-		return 0;
-
-	save_state = kzalloc(sizeof(*save_state) + size, GFP_KERNEL);
-	if (!save_state)
-		return -ENOMEM;
-
-	save_state->cap.cap_nr = cap;
-	save_state->cap.cap_extended = extended;
-	save_state->cap.size = size;
-	pci_add_saved_cap(dev, save_state);
-
-	return 0;
-}
-
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, false, size);
-}
-
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, true, size);
-}
-
 /**
  * pci_reserve_cap_state - reserve room to save capability registers
  * @dev: the PCI device
@@ -3771,15 +3649,6 @@ void pci_reserve_cap_state(struct pci_dev *dev)
 	pci_reserve_vc_state(dev);
 }
 
-void pci_free_cap_save_buffers(struct pci_dev *dev)
-{
-	struct pci_cap_saved_state *tmp;
-	struct hlist_node *n;
-
-	hlist_for_each_entry_safe(tmp, n, &dev->saved_cap_space, next)
-		kfree(tmp);
-}
-
 /**
  * pci_configure_ari - enable or disable ARI forwarding
  * @dev: the PCI device
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 3f60f00b538d..9d530f2c4645 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -247,26 +247,7 @@ int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
 
-struct pci_cap_saved_data {
-	u16		cap_nr;
-	bool		cap_extended;
-	unsigned int	size;
-	u32		data[];
-};
-
-struct pci_cap_saved_state {
-	struct hlist_node		next;
-	struct pci_cap_saved_data	cap;
-};
-
 void pci_reserve_cap_state(struct pci_dev *dev);
-void pci_free_cap_save_buffers(struct pci_dev *dev);
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size);
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
-				u16 cap, unsigned int size);
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
-						   u16 cap);
 
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 0ea5242fc6c6..0c5f3023b325 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2483,7 +2483,6 @@ static void pci_release_capabilities(struct pci_dev *dev)
 	pci_aer_exit(dev);
 	pci_rcec_exit(dev);
 	pci_iov_release(dev);
-	pci_free_cap_save_buffers(dev);
 	pci_saved_config_release(dev);
 }
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 7981118a6474..cf0188fda782 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -558,7 +558,6 @@ struct pci_dev {
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
 	struct pci_saved_config saved_config; /* Saved config space */
-	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
 	unsigned int	broken_cmd_compl:1;	/* No compl for some cmds */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

