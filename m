Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371655;
	b=TUEvqQVQiTwOX04AlT3m/k9j5MayP4Dh3cRGbHpIowdOpwOdFrilTk0rJk4vj+2QREQu
	 5SH61uyQRPjo0Fb96sRL3Nh5eaUpSTcSYVeL4fqpzLMNYEysovT0kVzeTuKya0wmnlNi5
	 SX+51P7qZrXdiPM8PxKlpV80j+333jlW4kRcPjBXomFQfp5RBJIILeRRKdBa7b7Zub0Wc
	 /Y7sA2tqtOzcSiNwvcxEF3UTXGZQij+WZ8IkSFavLtKRSnpXW6UDRTAxs7R3FCR/jOS9c
	 37hh0b6YtXvteNp8ehoAMEOdh+RzO9jiqslQ6ZmGYfAdLIsMq/NHF4acZZUN6Z6ce8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
	b=mmjKlv5TyMl1gcSP/qTs5uJWGi3Y6QIqq61O2SqNFfWSM6zowS3+u+Y9gVvJ8q6Zwn8H
	 muxi5fCGKiZBJX99Q0dsYuUh9rPRXUj8CzEu73D090LJ4H0o+QKUjLKgqNjk+6ZoffFPT
	 ltzRMBVpQ76el4fWfbOGh+Oi29/YZ+Sk3B2XjKYbuzXncl5azR93ceMxokzlQgc7ObhC6
	 GSV+uP/aE1a6G6y6X1f8Abo/xMt6dqCAR+LXvEaLgLPdLAjkaTwexsSOGrrUq91lWbzru
	 bc1hiF1UKU+dNBi8t6P91Kod86wXJIQqeZcpdAKHLTUQg8JkqKhiRnWbVhXTueW8O0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZguH2qxr;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C09606A6AB
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C09606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZguH2qxr
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfacfe8b8so1578304eaf.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371654; x=1797976454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=ZguH2qxrDlKeTrv3OXBSQVyqjVHSbuJe0o111WvGEhKINximr/DZBA3YqEfZtheM0R
         JYCJKY9jHvMrsRELT3BFFU5O6RzP0EdNtuOVizGy8HcH8XKpGM0cmLctIGvQlcMq9q4D
         HaMHPdnvnzCCfrXKyKcT07+dWYpVfeKaLgOIYiFeZlNyh0nc9xJ1RNUTIj2r7gIZ5VR9
         uelSFxqpOXslSqo2VlKXKGrz60X/mqE4TScc1yYOskQ7HAqfUc20vxl3jdIT6a2YWLTC
         kzPwe0jdWNkfQZEFQOfZKL47+BCfSJ2I8HdMqAOagyVEeLSyVr4na5LLavc+KQ/clxJH
         8RHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371654; x=1797976454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=ZTeP2UN60LMeM4jEeu8URzP+BNPIpGvNIWQLHgN/ozh3QMXhHhbhBayXVx0xnoa8m0
         8MM9+UZxDOr+szI7UDoC4AMC08GMTMC3VNQD5ukVGsUCGqPlZ/fVEL3dJKYBzM5TMOeY
         Hhh6g1Nd2VrGPtuOy3voC+7GVXBdEssTxuCWJzWqXE1KwDAAVDCwmft6UE/GctAg+CeL
         Sp2+i08oDE90Hb8t5vr8QjLRpWkOpStHTNRJkgixJiV7C5kaWz1uWJwy+GEa8LGt3bvU
         GIVysZ/ZFBRLcOI+hVHAaoPXaAm77BXfKJioPc3JRrVcePh6gkYjWHnK6l+rKp+gwWd8
         l8VA==
X-Forwarded-Encrypted: i=1; AL+hErGabqw9Nab66TecnzZDJCq6FtrtigbaM7NeGA4ChiCYMjv/J+KeUWzwECna+dWc2ScExxOc6eZhQEvs@vger.kernel.org
X-Gm-Message-State: AB4q+uE73U+E3zvOSRgwW5IGNvcm4uRCND9QjCHNBralmhMGK/QFmaoM
	rzFbMgKwzcpGMw/wdKHuIvBflsUmsZ4kz1FTYOO+DXvpiwmvtxy4qHK3LPaV727Akl8hQRH6vaI
	l477cgTEaCroKWg==
X-Received: from ioit2-n2.prod.google.com ([2002:a05:6602:89c2:20b0:9c7:75ad:5e7b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:603:b0:71b:7a73:de5d with SMTP id 006d021491bc7-71ffc569c50mr35825eaf.17.1797371653657;
 Tue, 15 Dec 2026 13:54:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:50 +0000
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
Message-ID: <20261215215406.985352-5-dmatlack@google.com>
Subject: [PATCH v3 04/20] PCI: Move the saved config space header into struct pci_saved_config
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

Add struct pci_saved_config, embedded in struct pci_dev as saved_config,
and move the saved configuration space header from
pci_dev.saved_config_space[] into its header[] array. Convert
pci_save_state(), pci_restore_config_space_range(),
pci_store_saved_state(), pci_load_saved_state() and the saved
configuration space accessors to it.

struct pci_saved_config will hold everything the PCI core saves from a
device's configuration space, starting with the header. The header stays
embedded in struct pci_dev, as before, so that saving it cannot fail.

No code outside the PCI core accesses saved_config_space[] directly any
more, so nothing else needs to change.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 10 +++++-----
 drivers/pci/saved-config.c |  4 ++--
 include/linux/pci.h        | 14 +++++++++++++-
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f3d58b5e7a5d..2b685df92a89 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1968,9 +1968,9 @@ int pci_save_state(struct pci_dev *dev)
 	int i;
 	/* XXX: 100% dword access ok here? */
 	for (i = 0; i < 16; i++) {
-		pci_read_config_dword(dev, i * 4, &dev->saved_config_space[i]);
+		pci_read_config_dword(dev, i * 4, &dev->saved_config.header[i]);
 		pci_dbg(dev, "save config %#04x: %#010x\n",
-			i * 4, dev->saved_config_space[i]);
+			i * 4, dev->saved_config.header[i]);
 	}
 	dev->state_saved = true;
 
@@ -2013,7 +2013,7 @@ static void pci_restore_config_space_range(struct pci_dev *pdev,
 
 	for (index = end; index >= start; index--)
 		pci_restore_config_dword(pdev, 4 * index,
-					 pdev->saved_config_space[index],
+					 pdev->saved_config.header[index],
 					 force);
 }
 
@@ -2102,7 +2102,7 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config_space,
+	memcpy(state->config_space, dev->saved_config.header,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
@@ -2132,7 +2132,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config_space, state->config_space,
+	memcpy(dev->saved_config.header, state->config_space,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 8c0addc496c4..26ffba2c7980 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -34,7 +34,7 @@ u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 	if (!pci_saved_config_valid_off(off))
 		return 0;
 
-	return dev->saved_config_space[off / sizeof(u32)];
+	return dev->saved_config.header[off / sizeof(u32)];
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
@@ -52,5 +52,5 @@ void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 	if (!pci_saved_config_valid_off(off))
 		return;
 
-	dev->saved_config_space[off / sizeof(u32)] = val;
+	dev->saved_config.header[off / sizeof(u32)] = val;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index a8075a246b18..1385ac94845c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -334,6 +334,18 @@ struct pci_vpd {
 	u8		cap;
 };
 
+/**
+ * struct pci_saved_config - a device's saved configuration space
+ * @header: the configuration space header
+ *
+ * Private to the PCI core, defined here only so that it can be embedded in
+ * struct pci_dev. The header is embedded so that saving it cannot fail. Use
+ * pci_saved_config_get_dword() to read a saved value.
+ */
+struct pci_saved_config {
+	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+};
+
 struct irq_affinity;
 struct pcie_bwctrl_data;
 struct pcie_link_state;
@@ -522,7 +534,7 @@ struct pci_dev {
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
-	u32		saved_config_space[16]; /* Config space saved at suspend time */
+	struct pci_saved_config saved_config; /* Saved config space */
 	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
-- 
2.98.0.rc1.299.g237ac43ce3-goog

