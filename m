Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908392;
	b=dlIooLH0kPoTmsmThSKGPq/boBlBTiTjFAK7YYF4v/nAwYrQpeEaC+vyGZ2gQAY9z/XC
	 8fAstMK2kli8R/9iG40lOZQiWouAwG+Mx0AOk4nRxLngLsIY6Y2ogHOShhR95QPA29bge
	 +KQcrI81JiIP2qvO6/8klhbzBX8iMOu8t52BDzqKiLdMOaJakWA5Jur6ffhbYf/W1dsb1
	 c9nPI0IN6baMUY6RiDp0sIeanHBy4hkmRezYRbLhqmaYRuW8EWpf1aJKNtU9Xx+OobJOv
	 DTibLg97NUGU3O0QIdZt31aqtVYHaCBUiRKtOIkmYkDZpvQfpIHt70PAXyrY6ejIagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q8clLwzMEqL/BGKPSD+JiBrjzMJswxuRGQNfeE6Zht8=;
	b=cEFAacMRiLp4U3sUFvA8vpZcQiJztNL+Y3iUHLL6VwNOaoN7Z0E0E+ytVTQZ3oxsF1nB
	 VF11Btvb9sT3YUULhl0vUjgCid3oHSdsQKSVgONcS5vFVWhcoKfAEZKxhjpw2IbYqOk9T
	 gMhurvkzEStBodS9Rtzh5/wwsX26sOzOdbt12AbEIMqt+mpZxknLUSPIENh60KgMStAj1
	 +GoXTvzVRWoW00vnXCJOLfFgkvicVjELiOz9pDxij0BPK3L8B/kAM0tMGZajL4HYMVsL8
	 wdHhsTJPadVSqAOYvnH2b0xG14mscgNvJj9Ku4snkYdyj8wl9Jsq4ZPuu1r3Sm0DP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROYOyW6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802CE606A32D;
	Thu, 10 Dec 2026 13:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROYOyW6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1146D1F00936;
	Thu, 10 Dec 2026 13:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908392;
	bh=q8clLwzMEqL/BGKPSD+JiBrjzMJswxuRGQNfeE6Zht8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ROYOyW6nH+mYi2n5YMBBCSaQDLIIt+ITdWrkz4CDI5bY6n69Fs/3bBtApmkod4b8J
	 lOLbkALW744/nz4x9iC5PIOTf8VHDsQol9Pcbo8bs1By+3eb6TUeSzUB6DBWPBskiI
	 cSpSzUZ3oPsB+D9rTDHK20Vpwc7mfz60r2SrlADjaZnVkgIpKnua35bGtR38UzaXIR
	 gpiK6uvEtuEHwtaSLW0Ir2xqU0exD0Wm1M0KzbGQ607EpRslTkQKlpZ7H/NIVqWTbS
	 jYpO4UI5f6J0wT9ccdw5JLH9BJoJmUnpCgJBrHwq5dUYV4EjvcQGhue+bNw/EanT+h
	 jSTWWvUZfJ6AA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	Chaitra P B <chaitra.basappa@broadcom.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 06/12] scsi: mpt3sas: Do not skip second data page in _base_build_nvme_prp()
Date: Thu, 10 Dec 2026 13:11:15 +0000
Message-ID: <20261210131226.2354828-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210131226.2354828-1-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When building PRP entries for a transfer spanning more than two pages,
the prp2_entry branch writes the PRP list pointer into *prp2_entry and
points prp_entry at prp_page, but falls through to advance dma_addr and
decrement length without storing the current page's DMA address into the
PRP list.  This drops the second data page and shifts all remaining
entries, causing silent DMA corruption.

Continue the loop immediately after setting prp_entry to prp_page so the
second data page is written to the first PRP list slot.

Fixes: aff39e61218f ("scsi: mpt3sas: Added support for nvme encapsulated request message.")
Closes: https://sashiko.dev/#/bug/linux-e6a8a450-87fa-4dd4-88f9-f846b18c4563
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 681ce8e1f494..0018c3f89f9c 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -2400,6 +2400,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 				 * first PRP List.
 				 */
 				prp_entry = prp_page;
+				continue;
 			} else {
 				/*
 				 * After this, the PRP Entries are complete.
-- 
2.56.1.987.g2ec0ab4260-goog

