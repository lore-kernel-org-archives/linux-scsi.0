Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371659;
	b=V9UvBgusLs7Dy/mGvyWVwLAXRNdqGfTounHS9TLDXrpbyqa7BhjsaNNZUykNO37jZls5
	 omhjvpLMJrVA1mW+Hbks4l9YfpC+Q2bpyMiy0NfyjPCD8Dor4tLMbWfM7bjJ9qcXOys1R
	 7vhN9iHfhk+OA7LU4KllWQLUykHEmPOqED3XfbEiUtce6H2L6ayQqA7lQ/WPbONK81lJX
	 HkU7cT1pZfOr+pjquNZAoIU45Bt7rJ4jTpFXiro/taU6F7YbHm/aMiRNCDR6/p5vKngZc
	 6VMT0HGJvyca7eV90zp/i71BIqpfKDLnbx38/o1BVnMIZSGKMlqDbzxRns3bjFBmjwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
	b=mYITaNFfyFTy0WJ+cFVNZNf9e0lra+6KpfymmYS9URWpdR55vVllTUgpaLZKQC/YSywr
	 4gRAWE8aLObIv8O5qA/Dn9qK6OUL+TmzTws1C1WOeHf8SO8fvPO6vlgZAeEpmEv58bAWc
	 G5UUbaaoVXUH5tGRba91f/kKvRbuvgOW7R7DQL2EavioYQmyTilr2julZHUQlAfB1fDZ8
	 9enfCFBI4yHU3QqPJi7gLg/kLIWR7w4ZynPJKb6XThCTj07zbX/9XGn1W+dwOKT4QcVot
	 M0jUNME3eRu31TdW5lX49bBx5stpxAQSMlOBNvDl5RTB4JrIkG2x9JSHRo/QzD0I4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="H6ntvJP/";
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8285860A3803
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8285860A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6ntvJP/
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71f0c240aeeso249240eaf.2
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371658; x=1797976458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=H6ntvJP/3aocHNqG3runuMyDCryuxH9SbGVK34vO/fYils/+7JyHCSQZJu5UYrZw26
         TA1+9nSYGVtfP/28y65rUQqvWK8C9oGkAlIEeMb4rtzicuDOVwJtUNk9K99Mi5N3MW2s
         EHgLzbc8nH0Vtkdy9/3kObS0YDkWJiin0rXoji4yxf9OryFOotaEUUcqt+Al3Wg4t5jn
         seAfKJEJeJTR6MEo859EZk9ibRVC4FjCQAW2wBmCvJgL7tdvnZBQ/cTPzN6AF/QnQUUR
         88A/e902eHvS1vjT3UO6UutmhNCtLsHpAVWwd9v8pX3maYgzHyGDifqr5ClKd5ITbEpA
         WwhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371658; x=1797976458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=XiNnRlPVkIDioF2FTVKdr9sdteAb6qF/gJi1O+x2fGQu4Dnn4kPX/2McXBqfrQLrDk
         5zbHdnNCu5HVZZH0x+TKXkzVCxBeJudUHOXy+Uy2IWY7eXfwF5sXBXWtMelTfdLDermh
         VI2KRGZ/8C1mjxFdAA+j11PBgOzRgv+xnZaWlVeOfmnLC1/p06aaJ6d8bnYcCqHE9o/J
         hFoHKJ+2yYWtXM808vI0EwVsRA/fJzCl3AexNrSZlvFv1yumICPYgaG8C5gfkL3u6lxe
         zxQzEX8N2/h0FZ73uLuNVu24rhDFijrmqyeTfGWAG9tMlFx6+beV/r3nOLePpksOViSk
         0CXg==
X-Forwarded-Encrypted: i=1; AL+hErEmCu+l3U58QDaBqLM5CsKJ4tl01pVjqoAW7WUu+riQNUQYjl3y55ZZruLbrIgNgtdPhgSAY5E4JA1O@vger.kernel.org
X-Gm-Message-State: AB4q+uHyl//C/WhsS/la9LZ4I6HMoaRs74fiLqUrwweIQemmnoEhkcT0
	Ob1CdHM03sDhBj4woTf+OimwgkI5qysc0wpSHmLkPd9wyS9tQPUqKnJy50sG8S1WvalZeBq5IEU
	cxXRz6N2f49kVIw==
X-Received: from ioty15.prod.google.com ([2002:a05:6602:172f:b0:9c7:7dbd:f35a])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:616:b0:71f:b7e2:526c with SMTP id 006d021491bc7-71ff347801dmr84612eaf.35.1797371658184;
 Tue, 15 Dec 2026 13:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:54 +0000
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
Message-ID: <20261215215406.985352-9-dmatlack@google.com>
Subject: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config store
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

Save and restore the PCI-X Command register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register by its configuration space offset during device
setup, in pci_reserve_pcix_state(), so that the save and restore paths
no longer have to locate a buffer.

Make pci_save_pcix_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCI-X save buffer is missing. A failure to allocate the
store is reported once during device setup instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 44 +++++++++++++++++---------------------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1b4028de81c1..c8884ce2d2f6 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static int pci_save_pcix_state(struct pci_dev *dev)
+static void pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
-	struct pci_cap_saved_state *save_state;
 
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
 	if (!pos)
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
+}
 
-	pci_read_config_word(dev, pos + PCI_X_CMD,
-			     (u16 *)save_state->cap.data);
+static void pci_reserve_pcix_state(struct pci_dev *dev)
+{
+	int pos;
 
-	return 0;
+	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
+	if (!pos)
+		return;
+
+	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
 }
 
 static void pci_restore_pcix_state(struct pci_dev *dev)
 {
-	int i = 0, pos;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	int pos;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!save_state || !pos)
+	if (!pos)
 		return;
-	cap = (u16 *)&save_state->cap.data[0];
 
-	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
+	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
 }
 
 /**
@@ -1998,11 +1995,7 @@ int pci_save_state(struct pci_dev *dev)
 	dev->state_saved = true;
 
 	pci_save_pcie_state(dev);
-
-	i = pci_save_pcix_state(dev);
-	if (i != 0)
-		return i;
-
+	pci_save_pcix_state(dev);
 	pci_save_dpc_state(dev);
 	pci_save_aer_state(dev);
 	pci_save_ptm_state(dev);
@@ -3789,10 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	int error;
 
 	pci_reserve_pcie_state(dev);
-
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI-X save buffer\n");
+	pci_reserve_pcix_state(dev);
 
 	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
 					    2 * sizeof(u16));
-- 
2.98.0.rc1.299.g237ac43ce3-goog

