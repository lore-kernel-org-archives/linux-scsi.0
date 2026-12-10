Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908399;
	b=HUwsX8mPY/e5BS9R85jarLxCxCPjzE9pr7gtA2FijJBv6qne/gEWu2oG5gAQeo3L7bUj
	 37VfjzAz3ePEYQGQu9a8CykK3M0asgeaehQjzOgyVV0IdleLS7ZNDeuvNLCYI63UEOMtT
	 lTF5H5JurEmN723sxRm0E8JDGeu6r90iztdMfAH+ILzw4+aGPEaTK9OtxEZhbzCVDBDoG
	 SMsl90OlZseozF1ghnrUaD+eJGr4fwEccbA9S5s+8CAoFqtKH9gOy8rM8dtv8i+uxOzOa
	 TXxnRLJbrxVi0FjXJcLzARH828eMvTesodsZFOD2uTWDOYDpoXLfHhVg7wroL6rmGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YrFPK2kRTcLoYxyGHkyRFz+f+q/hLdMIIBZ/muJebuQ=;
	b=CEhrwCqMwRCDQBQ+lxiFL/XMFL/mnqmFhbBGgMyhwPEoI9LcnujM4ERVKuqoLjluFP+M
	 W5k4xMVpj0l6Pn1t3yRcgUrsJz5UUuBB5KHgAXOAyQPqBptRfMfp/w/LCcql76uWviwND
	 Ec1hQG+4btE7Gl4kbLCn+Dqv9/LFqICTBp+oCZjA/es/poK0silLQqWjUwCg2Af2rG4H7
	 BCo9CNEOOenQKnuwmmzIGh4udLa95qN4h+WCpcmmuxl82ZOqGp2PzQC7ipx+21vG2hU+K
	 akdAmCnZi8JjWaFgyGFKgS7xRLX/cOpgjQTc/ISaKUm3odZsURxJ0/vz2FZOWK/wtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaEzXHIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6AF606A330;
	Thu, 10 Dec 2026 13:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaEzXHIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BDA11F00A12;
	Thu, 10 Dec 2026 13:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908399;
	bh=YrFPK2kRTcLoYxyGHkyRFz+f+q/hLdMIIBZ/muJebuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaEzXHIJ5Zl21/DkMaunxk2/v1CAOVwQYeKT0I8+WKn1QeppiA6hlmrKLH9y099Gk
	 AB1HxGInYkMOPeMfE8hr+DufIDULgolwiOI4zHYoyKL/hEzNHGBYEkPV6qAT5VpzQy
	 ZmYfTZT64h0nuyZhDhggdxz+hTp4AXAXMQnCyHmGqoPHkskpPrDuR23dCzIR+Iatqs
	 Tc+1VVirJ/DetJ0fqZLWSWOTIcc4St4qw83JElpxdJ351uLirjV+UzCafGmRyOYz8K
	 A4BmivbN9e71TlLsCy8llL3sCLc7dIqXiW405Fz/bY3Ma4mBxeL8B5Ofl4qjnrGg+A
	 HNc2ZbLONbHPw==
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
Cc: stable@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 07/12] scsi: mpt3sas: Only insert PRP chain entry when more data pages remain
Date: Thu, 10 Dec 2026 13:11:16 +0000
Message-ID: <20261210131226.2354828-8-lee@kernel.org>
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

The page-boundary check in _base_build_nvme_prp() unconditionally writes
a chain pointer into the final slot of a PRP page without checking
whether more than one page of data remains.  When the final data page
lands in the last slot of a PRP page, a bogus chain pointer is written
there and the final data entry is written past the end of the PRP page,
corrupting adjacent memory in single-page PCIe SGL allocations.

Only insert a PRP chain pointer when length > ioc->page_size, matching
mpi3mr_build_nvme_prp().

Fixes: aff39e61218f ("scsi: mpt3sas: Added support for nvme encapsulated request message.")
Cc: stable@vger.kernel.org
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - New patch in v2 as suggested by Bart Van Assche
 drivers/scsi/mpt3sas/mpt3sas_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 0018c3f89f9c..bc327633dd0d 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -2346,7 +2346,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 		 * page boundary - prp_size (8 bytes).
 		 */
 		page_mask_result = (prp_entry_dma + prp_size) & page_mask;
-		if (!page_mask_result) {
+		if (!page_mask_result && length > ioc->page_size) {
 			/*
 			 * This is the last entry in a PRP List, so we need to
 			 * put a PRP list pointer here.  What this does is:
-- 
2.56.1.987.g2ec0ab4260-goog

