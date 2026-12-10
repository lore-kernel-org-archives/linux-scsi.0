Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908422;
	b=ImW/LWAAvL3ifM2O24BDYr+vUVn5ATqeSvVmHzQoUyRSK+5CK+3zJY3ToHuroe+7xRpY
	 wPzYzU5gQII9JPp0LW3V+VZJLGq7Aulm9exGsu0aQUUrNEjiSSsHkWIHrUo1Gxupuo4tz
	 u+Y1rQgVDMH/vVyv1kKoJfCOWsMbZ++yUhPYEW2KJGxGn5Dhqc3DBKvnIOrsXkLdBFAaB
	 2X2N1Aad3ufUyuCA1YFt6aT3nI6UO+V3mIsAwSHHzo3vbxK5evv6cWmWRcugzs8S773R6
	 dcxTO6VFrXWW18QL+K2klXGNc9/ffTlmHq6ndWwmjCQdKJEItGEDmL4cs/v5T6ExtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EyXJGHTGXfNSsuUsNGtd2fupZneawuLRjwXuQZWYH4A=;
	b=SZ76oAuBpjTRP8HyzY373vARcX/8LSsDsUQOijmTXNwov57BCoDLE9rc2nQYUa51GuaA
	 LN8YNqSBQi01G+/sm5nKnjSyPVXOcaNzpEMqibAhUcpkooojWFWrNs3/zhYvE3Y2R37Dq
	 MkOYjgIHEfKtBGXFqmo7cwFD7SLXTFlqC8ZhhVHQKnpodTswzc/ytKkDyo4eMIGSsSpew
	 fBaafEaRZMxyYcAcT44nGFUBCP4jMl9CHfMjb66by9cMJEHZXineRuVuk6zDv6SubvgD3
	 T+gdQ0a1jGrJyfrSp4LtTzEum8HqbJqepNXg9/62z4d70GxJNdXyGNaZeEded26Y7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVelwqG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C312606A31A;
	Thu, 10 Dec 2026 13:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVelwqG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27B891F0092B;
	Thu, 10 Dec 2026 13:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908422;
	bh=EyXJGHTGXfNSsuUsNGtd2fupZneawuLRjwXuQZWYH4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AVelwqG00NdCT78jthAMZsFAGlXLypNeFiiv0xix7Y3A/Mr5URCUNbJqiT00bMqMN
	 N+JHxISrKshZqviSyQ+c7qRg0X8gSpD8QYO65v94RZ4x49S3VU4HuUG/K5bnevXicf
	 fEsDBSjhXgv4ZncGw9dZrwjUjRtf1wY6cE9dw4V0owvoipWS+H9Xh7gFMYdFUMfxeT
	 5r1wxsf9zinC8NvDwu26c/qLG/JUPQqd6f295pGkosaAUddXBZI8avEhgsCgoC0mpd
	 EVuFPSjc2vhWFsZExqaMyf4KXKDIImemAzVVl8J6E/EOyyN+JHgRB9oMuI3+8VREWz
	 0YlVS7erOJR/A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	James Bottomley <JBottomley@Parallels.com>,
	Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 09/12] scsi: mpt3sas: Clear diag_buffer pointer after freeing on resize
Date: Thu, 10 Dec 2026 13:11:18 +0000
Message-ID: <20261210131226.2354828-10-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

