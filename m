Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641105;
	b=n/tuuLTC0GE47HZN4lUF89UXPk1iQsLYQ3umBOrPSWZntc74U1Zjad5X1H5vqpnG9hXD
	 luPmdY9dXZlN3zCWiXadehVmBOl6vUvsBTED15AGtO0GgvqI+NaX77b1Jvp/TQG2teaba
	 /OC/1gqegm6za/7+/filRcNqVDjRErqeg6WKFefsmPaInWbMc/xujTNQo55E94MdoSZrt
	 oZ++mElc2m8vQa20s6Dv8MuGXPM/ToCVX9OoiNdSHD5MhroXnYIWvoGrJ3igE2/fe7FAl
	 Nim79RyS855skN8dXfagEq27cec/pZtAQiDTpoxi5yWy2J70OwUCtKNa5yX4fsNUBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N9mpwHdutS9TWiCG11VPtnSGv6HqIX8+OqE70h5Um9k=;
	b=3YdiCE315P5KQCHjA1eaYDuQmJOs33rGXeremd4merrKm/D0SipzUCAIfyGE/8d9jcS9
	 CUYg6JzRco2MX264Nx87RBEgeEGYlzu0WaTkemXNzxVnN8efZ1MluKlULJkOJ68KEL70j
	 SbVl5rbtAJwJoECzgdm8cGEo3BibOx2ITXyTjWX1bGUZJGkkPaa5LFvV8ZneOehRhgOes
	 daIqXW+Mmvc+TQnEnNEcIfczdLNDbMnhTqbRv+wvDLFYAlVFOjP+I4aSM6sllggfPi7WR
	 7yiOEHqdjfW0G+G9yK8i1Z0Fn0UESM3FYz4WeGmlvfFDTvt8+LkpAFTrb5qJ46nv1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQK6+B5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C35606A31D;
	Mon,  7 Dec 2026 10:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQK6+B5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C418F1F00A12;
	Mon,  7 Dec 2026 10:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641104;
	bh=N9mpwHdutS9TWiCG11VPtnSGv6HqIX8+OqE70h5Um9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XQK6+B5A23iSD50jy0kpgzfJlpT7kClf/woE3xe1aH/Iz7b8HffU9RJXDKj6HRKOD
	 Q8DJXb5E2OPrSPGDuMJ2xTz3Sp2n6vdq+fifUGn5+uwkAD27QubL1YzY3pMmpNeejd
	 NFfS7kS91Tb/4LX78yFYdujujeQb3rHgjMWgqcMYIDQw9k2/bJfEtE6tl0DFP0Ps5p
	 IpnwI21CrlJ8Ek2gy5x2BCF8IZDBVCK7DORG5rpw2LGKwWjS8BRuXw2ayzjIPAf1fi
	 7AAQKyuQpi3mcXm2SvllbSynutlb7dyUxCqJOkvZOVa73C7BH8Gz0LTANb0reN1Kzf
	 9C52058KfebGw==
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
Subject: [PATCH 05/10] scsi: mpt3sas: Advance prp_entry_dma by prp_size in _base_build_nvme_prp()
Date: Mon,  7 Dec 2026 10:56:46 +0000
Message-ID: <20261207105742.2643076-6-lee@kernel.org>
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

Commit d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts") changed
prp_entry_dma from a __le64 pointer to a scalar dma_addr_t, but left
prp_entry_dma++ in _base_build_nvme_prp().  Incrementing a scalar
dma_addr_t advances by 1 byte instead of 8 bytes (prp_size), breaking
page-boundary detection and producing corrupted PRP list chain pointers
for multi-page NVMe encapsulated transfers.

Advance prp_entry_dma by prp_size in both increments.

Fixes: d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts")
Closes: https://sashiko.dev/#/bug/linux-8f5d2d10-b8df-40e1-9761-1a753a0cf250
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 1af25a22611a..4adafd67709f 100644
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
2.56.1.915.g69d5ec7298-goog

