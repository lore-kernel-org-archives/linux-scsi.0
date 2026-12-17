Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530683;
	b=DNcnr7/AlCWaRXH3E6wEmMRtp33hAzEIAcX9rJWGqKjTqshUknuMya4YqLscnQszyKrJ
	 AV9ApXjylu305KlZABiDdSmAqPVhOS2oAZdC3gPl5MiekfaxDj0bdXBUcptjDcv65T24R
	 6YE7eQ98mFRgMozeGMAxL1Ukly5mONUeQGQPhscrq29SrRJJ7Miwipe/EnEpGp75FWILl
	 U/PfDm1BmnVK1zu0YJ72lArYc52fGT/CxO4ZlxbAErQrTU00SQe3G5lLSJd18MWNOLPqC
	 N+13UHe3Dmu1lPLQIeidcyh12r1PfjVurR0PyG9mKAOLUtfKizFQbAoxy00/ONJrkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gr6fdv8j9bHEJpdV4H+/tJcv1MGX6FcfN3RBg9SRvsQ=;
	b=Rca+dv+ioIGlaxVe6dt83/CLAwbOtOhSLcxcBTIb33SElomIFPyxYsEQx5w7kMtbVlRq
	 sO0nyPSk/hTncYbgLd1wfTEGGd72nj/v331hSCLhdkdHelLmTXPmLec7c/Qh2H4NzIM3a
	 wBR6mNgk+xenX/x2Fmfu272yO5oa0La49+RDGnQMF4VbRxJUtWkVt+OrGoP8q+qJ/EjmP
	 kGRy7VjsyLTG0s5vYm42dBVoes4nYxt0wlSRY1di7USsqc0bNjrEeDhcDvDxvCs37fSIB
	 kHVQ8O5V+OHF3QTqQzTrN0wzsoGWxaUrBTB7c+i/fGDmmVwQLq/q7oReC6pyHSnvVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdV9k2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D78606A686;
	Thu, 17 Dec 2026 18:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdV9k2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B551F000D9;
	Thu, 17 Dec 2026 18:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530683;
	bh=Gr6fdv8j9bHEJpdV4H+/tJcv1MGX6FcfN3RBg9SRvsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZBdV9k2iq3ix+q5wu7/IYgiQHINeUZuaEMtm0mQx9QBUqn7v52ORuUW2yIakwXbss
	 U9iEmyobAIBaGSXV61ZhgyY5aSuQQcMEF7sKt6S7jvDC6G9aoCGn2NyDbFAiUYBRt0
	 M/FXqCgqZrGSW7PSu0GEc+Qxx+ym2z3St52F6Juy0BB8hdBzbjHNZ4ge11lsBIGcaH
	 I0ChdTPYG4YUl8n5mDGDlejIgKNEU1mNkQ5opl7hnlpdyY70Zekpx7GE5W5Gi35dow
	 u7mb6fY9JH8h+ldvbKqmj+Si4XEzPmwzAYurl7COElllt94PvapYX++enQdc8N+9l/
	 JJOQzTs2p3iLw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>,
	James Bottomley <JBottomley@Parallels.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 09/12] scsi: mpt3sas: Clear diag_buffer pointer after freeing on resize
Date: Thu, 17 Dec 2026 18:01:50 +0000
Message-ID: <20261217180314.3449707-10-lee@kernel.org>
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

When re-registering a diagnostic buffer with a different size in
_ctl_diag_register_2(), the old DMA buffer is freed and only the local
request_data pointer is cleared.  If the subsequent dma_alloc_coherent()
fails, ioc->diag_buffer[buffer_type] remains dangling and is double-freed
on the next registration or during driver teardown.

Clear ioc->diag_buffer[buffer_type] immediately after freeing the old
coherent buffer.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Closes: https://sashiko.dev/#/bug/linux-e5767ddd-1317-465f-a4cf-1601a3f6ee4b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/mpt3sas/mpt3sas_ctl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_ctl.c b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
index cce81ba6d420..a9456e802871 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -1796,6 +1796,7 @@ _ctl_diag_register_2(struct MPT3SAS_ADAPTER *ioc,
 					ioc->diag_buffer_sz[buffer_type],
 					request_data, request_data_dma);
 			request_data = NULL;
+			ioc->diag_buffer[buffer_type] = NULL;
 		}
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

