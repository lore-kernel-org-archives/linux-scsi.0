Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908385;
	b=YCsJDjoToIrnVA932DcIOBf4aGEEqHXOgEAbcneA7A/l3ZKaFytQFhC3UNuegXXpD+P0
	 UZNESJSmb1yj92Iy3nltklPetD0NS3Q/YNORkltDgVdFvP2OJtwwQ7mizNt6jEjaGLQAL
	 lPK3DxC4yUzQ0IvNhGiKHCJLve29yvRr5GXOPmR++eLTOMvR0lD8DaQZsPq8zYHFmlFME
	 NM7ZdB+Fq4skMpQiNfwq+duW513xmdhUgdNrlHz+pDi8grdFwy9WRAgcdQLJZtSAC1MgI
	 FDwbySQwp45NPCcnbMTME4goSMi37rno4HNicqiHska3PKzoZzcq/80Q6ipIx/G1sNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xif/NyX13uOneNLO0vz+jOh3OKKvxCviLC0BBu2AMXs=;
	b=upWOqh116krNnut/0+zWjM7IKJLQRWJB5OIr2MRMuSsv8I2Gr7ADEPE/5Q+0cyBQbncX
	 hzk5H33eopxCBu0Ehcpd999Idjvt7WKBJJbhvDBx+yVdhoWQtoVpo+N0CnEWZB6xSzX7Y
	 J9Fwzu036NNaY+8SLH8paGTZ7Nmoqj1HGhhockwqj/lLpsMcZQ5xGBX4r6TNnr7xVThee
	 CjPscLDvlYFefG1tk12yV/NBwMm0oVu5nzT+Lih2lF55OSIgaQuggpTfk+l4B+Jfeo3th
	 hx9/sdxA7ZOVwTuFDxu75D0SGztpO3AiE+/fTjpZJLqFCb7elNoDIajUYk5nZreez+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJNdx26n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9FF606A325;
	Thu, 10 Dec 2026 13:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJNdx26n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73421F00936;
	Thu, 10 Dec 2026 13:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908384;
	bh=xif/NyX13uOneNLO0vz+jOh3OKKvxCviLC0BBu2AMXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EJNdx26nvhva29gGWSkHy555U2p80js54LrJ1jqm3S9gG72Jq/iuB4klA/1Mi83YX
	 HMVZRti2gL/hBB2f3SXsFx3z26l9WPaFGSzGWbpWMZntcPjYR9MRK/34odQ/6jYnOg
	 znyzS2sM1yqur0mQEx2UxZeTi1GDHrD7l1daUFFkMWwCFQdHl2AIBKCl20OdKcKapp
	 Ah57syRqVtGKmlKhpJLj/gV4GSTPRDrMTd8ZXDv+4dyt//SpP52oDwiMSDksP+wwwS
	 bgNPBfIMfcvIph1PtWLRJCEQx/liSDhr/P7IVM1l73KUIV8HPXaOTNz8s07+Ny5G6f
	 SUkckUVYVjS7g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	Arnd Bergmann <arnd@arndb.de>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 05/12] scsi: mpt3sas: Advance prp_entry_dma by prp_size in _base_build_nvme_prp()
Date: Thu, 10 Dec 2026 13:11:14 +0000
Message-ID: <20261210131226.2354828-6-lee@kernel.org>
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

Commit d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts") replaced
the __le64 pointer prp_entry_phys with the scalar dma_addr_t
prp_entry_dma, but left prp_entry_dma++ in _base_build_nvme_prp().
Incrementing a scalar dma_addr_t advances by 1 byte instead of 8 bytes
(prp_size), breaking page-boundary detection and producing corrupted PRP
list chain pointers for multi-page NVMe encapsulated transfers.

Advance prp_entry_dma by prp_size in both increments.

Fixes: d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts")
Closes: https://sashiko.dev/#/bug/linux-c96b2152-a915-4a2b-ba5b-513b837882f9
Cc: stable@vger.kernel.org
Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Correct variable name typo in commit message (prp_entry_dma)
 - Collect Acked-by tag from Arnd Bergmann
 drivers/scsi/mpt3sas/mpt3sas_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 3df792a906c1..681ce8e1f494 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -2359,7 +2359,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 			 *     contiguous, no need to get a new page - it's
 			 *     just the next address.
 			 */
-			prp_entry_dma++;
+			prp_entry_dma += prp_size;
 			*prp_entry = cpu_to_le64(prp_entry_dma);
 			prp_entry++;
 		}
@@ -2417,7 +2417,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 			 */
 			*prp_entry = cpu_to_le64(dma_addr);
 			prp_entry++;
-			prp_entry_dma++;
+			prp_entry_dma += prp_size;
 		}
 
 		/*
-- 
2.56.1.987.g2ec0ab4260-goog

