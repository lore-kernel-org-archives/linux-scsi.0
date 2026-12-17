Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530647;
	b=jDkJYI/majEQFMNpRtuTnZewPUO1pFfG8J44/tn5Wv8uOewFMG1Z1HFIuHSiLdt3vZvb
	 2saF33OraDqGzIxtJ4XdC2uNbrKcCfZC7gHzhRYD4XHIhV8jiu3hohiN72X2hhYLpx0Cs
	 zFfo5TFq1GAzHPFkCF5fLvpre01W/1Nv49jbbYceo8CHxhfp9mBBTMVS4tCas2YLmLwvp
	 xCmQ3SlfsZh7s23vtGMEqMYsRzDDiI5SgzIA6p8cccjLT/Ub4ULBbcPLLFIlx7hEMTcTN
	 a1KQPq0kKPgMJM1ykhzoVaeaoHVhRGHRGx0yjrX4usMruiR9MCGDhN6Npsno34t0WAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ULXJ24zWYOVST4lmmXrRT3RLfXd25laek4EGoXPUT0M=;
	b=ziPbcahF1TE2SbU6BDu0ac/DqQXvDKBPT2+1NIY2/d5HLcjS97kRpzf9iXutGiYDKPnQ
	 Xye10USDw2/6WaeIDMD8RxNomVzZv8CZklmb4Zh3Sb3jw9Hk1SRJ5EWIxBNT/AHspki+9
	 euXxn9diStlKR+mUWgs4DuyMNcTr9owvplXydHEr1XHK7TSOO+XEBitbIKKcKtfDMF3CH
	 cdkZN2heYeVbH5N+68QsFjIiKIb308a4w8Y/6jAR9NftyzSK7eAslVG7P1XvlZ3Cto1jA
	 +fZjv4crxIJEXpfnQQpqeD0W8apR93SrDQCn62GAJt+gLV5hQbFj9+UaaD2cyEdu0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee6V33lm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0BD606A333;
	Thu, 17 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee6V33lm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC701F000DB;
	Thu, 17 Dec 2026 18:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530646;
	bh=ULXJ24zWYOVST4lmmXrRT3RLfXd25laek4EGoXPUT0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ee6V33lmrB+oT7EQ00jbtdhDs9qExi7hYOpSPKhbqAscpdh/iRji61dUB+ReermpQ
	 dzPTh8fIQocA2tSS6cjfe3+w+6+eASttX/uqHvpSoPEx2brloK15eoUHynx7ZRCbvt
	 dk9bwWySUaZu7Soc68PeknoDp/j+X0LziwF2D58LQ01XEaKmf5seUuqOXpI3ojjBN0
	 twX86Tv4oYp3W36oDmVMq6I3Js1jxajHSRENazgxzzWtnBRrKFRxi74TwutkhdTW+Y
	 xnP3ic5HGrsHd5O4A/tkS/LHKQ06yjoBYpiHvb2KoK3JkdG1TG3r06/roEQQz+XS7I
	 mOnZS3cKIcfzQ==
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
Subject: [PATCH v3 06/12] scsi: mpt3sas: Do not skip second data page in _base_build_nvme_prp()
Date: Thu, 17 Dec 2026 18:01:47 +0000
Message-ID: <20261217180314.3449707-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/mpt3sas/mpt3sas_base.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index db0f6a7000d9..f1f99bef7e5c 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

