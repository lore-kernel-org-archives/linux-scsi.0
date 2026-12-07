Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641121;
	b=G2dWy8w0lQORfBkK9ZOBTYQBRmueUGUrtLDcFbL651e9H1+pf2DOWSz5qq6XjZXsYAnR
	 /g22goYenW5vapae38bV3yW8r3gjwzZolet2RUjuu7SGC2wOVAMYavq5+oN9OHYTxg6Vy
	 yCv1pT7h2qrH/jBJPQ9yXy93CEM41IjGhKR4Fh58P/7pefHZy0yO1r0gPfxrRJU4vjA6K
	 cVIhUfLh7aSFpUYWrtvuoL5fYwCYbsU040uUMTf5WXnEyW5s/Rh8TlMXq3yIJd+8/6Jlv
	 WHq0yPDaQk6bS571Cy+7IsAbP6aYcd9vCJWzuIBFpZgGEX5jPzNBgGlfMXHGcNZIvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AYhfvKb9cUK5P/XcJBUQuCOEA/8tsU45tD6EcBqlc0I=;
	b=F/L+hrgbpx0yE+cm2Fd+nHWOIKUB/ZlaezK3pRsJhzykdsV0LcDPtKFPP4lD0of+JCBf
	 v2VaHzXZk4GkRChBYS2frFhanjFl3n3GvLOklVkZoYNUqIB8/ssHTETutWA/kSPDAKBIq
	 7nPZk0KWidxNBKwf707+iSXg9knIyYIs8S+2uYuCdFn0iYid69qo0qsBsylwyI+tL7wV9
	 Teze8zsVmtOGU+dQXkWGcVdiOCw7REvof/TcqYzulRbCyzkYRKZOdZvmH1AA1AgsnNTOs
	 PLX6d3p3sXnalaRPQFRDsEe0Wl0XdZ7+8A7xb+aUf0SI8p+gOVRN8cauEmeJxiTqW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X428McQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F86B606A31D;
	Mon,  7 Dec 2026 10:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X428McQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C6A1F00936;
	Mon,  7 Dec 2026 10:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641120;
	bh=AYhfvKb9cUK5P/XcJBUQuCOEA/8tsU45tD6EcBqlc0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X428McQfl0CUQprJooXwHaA4uG2ITSjOQKmmNTQeg1CE8iA9sABv8QOlPBGv2gNbS
	 0g3btcIrDMnWOZdb2fUTuE+Gb45Oh18PQ0uVawOuH/akUEDgrMUu+PSDGdbIRiAduG
	 vOj7VSX4QSiVbYZ34t5rWAFoEaP9Jp0ss6XvoDdCA2bQKvJZzlzxUJTirWX28sa1sj
	 OB54ZC59dJRhY17Q7Rv19WrKuKn1f8kB+jG9GrPyOmRPzHFupJmLY7WdVGsLykZJ8k
	 TbueBCIR0eb51kEuzcO6yI91zfbbVrjtZOtaN0ZFKTxfAEdPvMLK/acMfETq2HxuhF
	 FmFykpwUjHvwQ==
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
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] scsi: mpt3sas: Clear diag_buffer pointer after freeing on resize
Date: Mon,  7 Dec 2026 10:56:48 +0000
Message-ID: <20261207105742.2643076-8-lee@kernel.org>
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
index 8bb947004885..d18ab3411639 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -1780,6 +1780,7 @@ _ctl_diag_register_2(struct MPT3SAS_ADAPTER *ioc,
 					ioc->diag_buffer_sz[buffer_type],
 					request_data, request_data_dma);
 			request_data = NULL;
+			ioc->diag_buffer[buffer_type] = NULL;
 		}
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

