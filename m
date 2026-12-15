Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371668;
	b=2kBQToU4xbIVrPBZgOZS9z0Ogj590v0BB4gWcgJpplf7oR2v5YxvdnWQH0AWbU0FGiVI
	 su0+N+gFysEi/OhEJwthIwdZBKti5ICaBVLkv4atYPp+cxtJmfBAUVHfsQVS6exYOFhrO
	 7oLNUn5fxuCRJe9yjP/G84jIOFmZHYF0M5IrzAorT99q4NLlpSLPL3+CEZqAuhld78yoy
	 DyOKmWhSsMJeM+7U0Tu1LqJj+InlxMToPxQ0FyYGZsRW3Nsa5poG0LW7XExBFZ9XOS9qp
	 7ELm/XWHrW8VsRQjdpcx+rALlTvi4Z/vrJNFHds7/7Fclq+WOucrt7fjY6Gz9EsqgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
	b=wEEsKRWYWKjiCJaXuFdT2WI1GMiPjeEa5g8OLSS0yKSDc1KCg2w9ceOrYlVeb8xL/qw1
	 rnh/9VgS52i0PZJ5Szyr7FR/eI/vdV7HFN4VsjQBi7jCwEqupvymy4jTjGilWFII8JDS2
	 GKckqS14lShrEca4QTL5H9GNKm5OmORXtXwxvi5xbatMyU10K/vmrJC8BotunuBWPtSv5
	 7DqFsUm9FZpjIlDBQ7lyZOY69mx6W9q2SwzGB3z6neQJcBU8UjuaS2ci4BtXdztW7/XcG
	 /0aQl7na+4+Dgqa0KuDbDaQaYbArFB/AdmcwKeAWn9L6ysHsf+IUmb8Qka/uKq27qiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RTudbgoj;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B37F60A6F43
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B37F60A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RTudbgoj
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71e0362f735so864412eaf.0
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371667; x=1797976467; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=RTudbgojG1t50msZC3ovgvVsXxte5AAcAYzDu1U3CcnoqyUz6leDHlyIgIpqY3l6VN
         rNBg7c4jScbe4mQRzTFtAR7fanvThwUQ7j35t7rvozpkqI0Q2YxznT7tD2GH3xxMNQLN
         nNLwljjd0LiVtHH+zdGtQhbN/E2/xOLDt/eLHJpeS5XpAccHUc41jIq31Iq6MFqFg41m
         Tkd8vn6gVx9/R5ICtatUSrzdBGy7bCAar+TAqeW0N1hU8S13UAKy4EHQJ9r6ltxDGuZO
         c6/d+djzYUDQXPKmMFhEl425nHrCePMHht0aV2gYTSE7vifYPgSYDGTiDO6IEqQCZ0Uc
         JiWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371667; x=1797976467;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=FXitttpa4Nv+FTfJ0oneILML74ksQgo22bgAjYhrXRq4y/xBR6OpG1e9AuIEx///R3
         fHzxLxczTCu91q5Im290fz5SK1FPR058y8ZME7f+9eynpBtBLaCF5Llasu3hNUgajEgp
         7axYUQLy3SWOBcZiYpS/ru9sKDQgy5nOG4SIS6YZb1z3l+AOdcwwJYL1yOT7z/bCCI1x
         XAsk+ZdSsS3BDkv9Z1IYsoqeRcearsC/eF+3XAUt4wZMEr1NMyNiPEyTahoIbbJacrZs
         fHvz/4VOvQvyfruMrYIiGmBcwTJt3f2565GqBFHOaArZFpR5aq5y+KE8lojkPhStDmx8
         rg5g==
X-Forwarded-Encrypted: i=1; AL+hErF5HnGxrjzVvveY/4FNfmfT/XcPOYC0E97SsLWj0ZcYPIel7lVOsEOzEzeHyz1kSTITV6/Ck/BUVWY7@vger.kernel.org
X-Gm-Message-State: AB4q+uGbUPAvdUUMmuTmSk2PHcbLkHYJK3nEv47sitxDjwRFjQIjl4j4
	nHTeRxqsjsZDOkmXNikhDlSq0FL7AIC/VF0SLnsw+Fe6YtIAsHmsDrwEEiY/u0/4BNVMm7iGR/L
	Hvo/WyuUM8kzVIA==
X-Received: from iobgr5.prod.google.com ([2002:a05:6602:4f85:b0:9c7:85f4:7637])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d4:20b0:71a:e0e8:bbeb with SMTP id 006d021491bc7-71ff7ec53d8mr47730eaf.88.1797371667171;
 Tue, 15 Dec 2026 13:54:27 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:02 +0000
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
Message-ID: <20261215215406.985352-17-dmatlack@google.com>
Subject: [PATCH v3 16/20] PCI/VC: Split the VC Resource Control restore into a helper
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

Move the restore of the VC Resource Control register out of
pci_vc_do_save_buffer() and into pci_vc_restore_res_ctrl().

Restoring this register is more involved than the rest of the walk: the
enable bit has to be preserved across the write, the port arbitration
table may have to be reloaded, and the VC may have to be re-enabled
afterwards. Inlined in the middle of a loop that is already sizing,
saving and restoring three kinds of register, it is hard to see where
that sequence begins and ends.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/vc.c | 51 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..5b507207d56d 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -168,6 +168,37 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
 		pci_err(link, "VC%d negotiation stuck pending\n", id);
 }
 
+/**
+ * pci_vc_restore_res_ctrl - Restore a VC Resource Control Register
+ * @dev: device
+ * @pos: starting position of VC capability (VC/VC9/MFVC)
+ * @res: VC resource number, ie. VCn (0-7)
+ * @ctrl: saved VC Resource Control Register
+ */
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
+				    u32 ctrl)
+{
+	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
+	u32 tmp;
+
+	/*
+	 * For an FLR case, the VC config may remain.  Preserve enable bit,
+	 * restore the rest.
+	 */
+	pci_read_config_dword(dev, ctrl_pos, &tmp);
+	tmp &= PCI_VC_RES_CTRL_ENABLE;
+	tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
+	pci_write_config_dword(dev, ctrl_pos, tmp);
+
+	/* Load port arbitration table if used */
+	if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
+		pci_vc_load_port_arb_table(dev, pos, res);
+
+	/* Re-enable if needed */
+	if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
+		pci_vc_enable(dev, pos, res);
+}
+
 /**
  * pci_vc_do_save_buffer - Size, save, or restore VC state
  * @dev: device
@@ -311,23 +342,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			if (save)
 				pci_read_config_dword(dev, ctrl_pos,
 						      (u32 *)buf);
-			else {
-				u32 tmp, ctrl = *(u32 *)buf;
-				/*
-				 * For an FLR case, the VC config may remain.
-				 * Preserve enable bit, restore the rest.
-				 */
-				pci_read_config_dword(dev, ctrl_pos, &tmp);
-				tmp &= PCI_VC_RES_CTRL_ENABLE;
-				tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
-				pci_write_config_dword(dev, ctrl_pos, tmp);
-				/* Load port arbitration table if used */
-				if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
-					pci_vc_load_port_arb_table(dev, pos, i);
-				/* Re-enable if needed */
-				if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
-					pci_vc_enable(dev, pos, i);
-			}
+			else
+				pci_vc_restore_res_ctrl(dev, pos, i,
+							*(u32 *)buf);
 			buf += 4;
 		}
 		len += 4;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

