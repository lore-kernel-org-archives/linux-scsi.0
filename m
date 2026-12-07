Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641113;
	b=29c+Mh/BIOxkEAKSGSFI2YtHkLHeD9G8styWLkj7Vk0YTiarSHyb4srdRqjyIBdaxy1s
	 rZiYHlFH8aCCk6Mcl2ZOPkjl+Eb8PCELdziA2WgMUsx1/NyZ4K78CJDKf5IzmMt+kHEXC
	 IdlSAjJBE4pWm/Mdrqhm3hS/RrglYKy9Otp91cptystLoAL8EkMtG7buwdwDROcZGYMzg
	 iTX4fDvVJ5jkaY4/wkb5ewR1ruIdIfvigPA25NWiRa2FVfENoch/PGmx9b2yPc8/oRQB+
	 6eYHzsNNLiUrMVH3PG0IAVb2nv/KdNUBUjrkcprCD/xqqSV9jUDVQTrgEbN+xz7C6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LqBE9fLJw5h51J0aCLZ2iUj3ib3J8ZxhLY6cFwkbtKA=;
	b=1TDk5w/mOZ29vNLb5Xin4JlQ/AJynlqpYpld0+6u/6tIJt5fNmCZ8PiCyPL4vXPbiRGu
	 nHSRBnYum1+yuK4c0s3w+YEVvwWnwrlPPK3xSDzykH7m8gcaMSABOWchGhybh6BK66p4B
	 IkLfGMD33akWvjxR94kL23NyX3sMau7pYakFxjj7Kl8trZXyT4pQ4Ra6reAGTYiwEMOLu
	 JW9M/vc1ZNfNNP0TYFdFp+JKA16Mp5/h30i2jKpgu0Ng1Y9zjXTNrpWWlPldJCInFf36N
	 lFuPg6aGOKlr481P/RT3OqgTdpxPJfoYs/JQWjD5EZTXhrTNnLKbU1Wkl9bS67Q3OSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5enuqUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E907A606A324;
	Mon,  7 Dec 2026 10:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5enuqUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85DC1F0093B;
	Mon,  7 Dec 2026 10:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641112;
	bh=LqBE9fLJw5h51J0aCLZ2iUj3ib3J8ZxhLY6cFwkbtKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i5enuqUMTuiXj29ZVnPiyEfmFCPtqFJs8RkSHrAe7AoJkIliSVkmEzn4x5bljmXXf
	 +sdzygFSbblV8YZqkSkOQ+o3NUma2mN+nCsFFuWWPpRud4hOOAhJ7q24iWDzkQWQ/1
	 TO3SaiHOcuUtxJ14GPfLcRD8cRlb6KLQLLOUBCSLkkdYKxlR68ruoOUokfn+01heuK
	 pRyzHkve5jLmyInagJfQFBtAt76a7kcNhUp6CaH9Q3h545Ji0p8Vs/j4mR5kTeoLCV
	 xzs+cnRIgmB8DLOe2EGICMa32kAicTWsYrlKWW7X2PG4DVMMZ0e8r9sYnh4EC4n8mS
	 pkdKJZ1WiqA8Q==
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
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] scsi: mpt3sas: Do not skip second data page in _base_build_nvme_prp()
Date: Mon,  7 Dec 2026 10:56:47 +0000
Message-ID: <20261207105742.2643076-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207105742.2643076-1-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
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
index 4adafd67709f..9ddc01f7344e 100644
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
2.56.1.915.g69d5ec7298-goog

