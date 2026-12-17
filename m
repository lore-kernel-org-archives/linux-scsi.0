Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530639;
	b=XOS1/B9VH1w6Hh4xg8yq9FQsIw46OTCqbc6qMxpGCW2J/1gVCeHpk+PR3CtuFw+4sb68
	 DRY0VHMRlno6Td8Z++moNGPWCV7eTpF+B6UrggFsqG1CD3RfcTlMCuwpTDKWvl/+H8PoU
	 zvKNLfHzc+yGAU4T/w7sOH2VCbEbtidokE6FgMvtDOxIrAiQ9MMaqsg8kT+0yk7D3lX5T
	 y5zsRO5gwT7aCIdWGIJfL0ufRRYUYOrGXplbBjruRE1LDrbtXjzu+SLlrD+xgsrbqjKoP
	 26Zeiz00H8lsb3z+Gg+IGB2aE/fCPpwJqdvc+Lig1W158ZJdK7DwD0S+6bo5MJLVMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PK2/NtZWJI1yiyzomgscmvF8f9TmYKTQJbaI8BAbaKg=;
	b=QIpYpF/fqwfGB4LkBG5EjD/3LCZ+/NIp4F4pLdNRMVkH4WMznArRX2hlIwFCGVifMvuc
	 lLBfAEEUSpa+0uFGg8iL2jD1BHZuq2iuM0kbOhSgofphTrLc24lEVEB7K12gIdHIFD57Z
	 SoALzdyWwsS3ZD6DatJcAtmY/h2KeMrRV7/1IakMPqvAZxyjL1L2NhHt+38HXRhocMejX
	 ACC91SulR10fHhTx4i967TWAj2Nb0iTr3kRw9BUTxffJ7gmrqZ3gdnHluMhB/s8PBWWzk
	 LE1GYLL+vfWmURpQcVmcPIRQThOoxfD6/XWvQf2vpqcxDcXEukrLQqJ2SDDqovH9X0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qikpct58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFE9606A333;
	Thu, 17 Dec 2026 18:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qikpct58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB1E1F000E4;
	Thu, 17 Dec 2026 18:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530638;
	bh=PK2/NtZWJI1yiyzomgscmvF8f9TmYKTQJbaI8BAbaKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qikpct58wCjyzkm6URR/gVcuYYSFwjmq6WdpXIGHi3rNH84wDOMhu3Rus7kEjgyJ5
	 rjvWcWYzS/PqTWkt5R76zYYDKU/zmu946Al3mSXU3LgZI6XiQJQr5+5gfHNuNSyRcY
	 r4GLYEa6o66EJ8nde+Q+gXi59e7+z7TJgGg7Z27p4DHUmGyNR61eCdzIkolK2VbIrT
	 06McE4yruGI1aaTaXXvopNNELxZKZeeKYKEO7Q9NzdF6L10Zc8R8a+uKtiWFPXnzLx
	 xBdFRfqZJpRg18HpGCC1+qTqb5VsW7nkki1LT0bavnPtGf4C8lgGYbk4m/CsUhn/ZC
	 arvnrTapymQAA==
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
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 05/12] scsi: mpt3sas: Advance prp_entry_dma by prp_size in _base_build_nvme_prp()
Date: Thu, 17 Dec 2026 18:01:46 +0000
Message-ID: <20261217180314.3449707-6-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Correct variable name typo in commit message (prp_entry_dma)
 - Collect Acked-by tag from Arnd Bergmann

 drivers/scsi/mpt3sas/mpt3sas_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index b33a3e49608d..db0f6a7000d9 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

