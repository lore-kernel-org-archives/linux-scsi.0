Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641090;
	b=O/kKVY5c3AOHDDn5Kezz9S9UDCAUSJNzhPhrPw2JzXO6Zcd7Lp8fRFkR13Ts7C/Cfbyn
	 31kfuBG6FGXdW4P1pno01fhP62aZ5O2yV2z7hY6+tNCt18cBxMdEAl/m9Ot9Mc7rTzSl1
	 BUVhSfYuXGZYNNQcULeqcO9QOWgBtHjG1E6nr4LTUlfd4fKFyUvo4lZ/3lIWpqT8kPcaR
	 OytTxDVvk+T8YsJ+ZQ3KKL2QH1JCSKVCwS1nB4Ir4SfyHRhDTpLj/vHs6lsKA43qMPl56
	 FxVlz9oxzeRrpgVbmn1hya9QKZwPIzi71iYfLhezRV5at+0Auq6puktbVAke8i9AZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rl7rCBo3w82iSfyAyOgBcbWpkWIhZyJxBlnIi3qTFcY=;
	b=Pc6Y634QZ4OSi/lsCV9mecG1edurhEA7pEDSIvCKM98y/CL9Wt4g8WSRqeOPd+fmUmbs
	 vD6o0E6kuWwcp6Nu7Qyv84+TFjyDbJod9EmJ7g0RzRfZ/+YzdkgWQIGlLDRnSkR7dX1v9
	 azqWz59mH4LOQuEp4201ZdGs4omSMPjbX/buPFIUGhtgBbPnox3E35psNQ5oGQvUHNOeA
	 qQ5S+DXmm8nU032oFuUYzFq7bJKpgIhbmF/ePLdKO47+ANNzsFE4rL5cGjA/BeGBOMKvi
	 MxItaYzbKE8JMhoWugg1MJwOdtFIuwgO0c2K/hezH7AaOvYFAZzJT35HEtWcIWiSrMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBUVZaGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02916606A31F;
	Mon,  7 Dec 2026 10:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBUVZaGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB581F00A07;
	Mon,  7 Dec 2026 10:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641089;
	bh=rl7rCBo3w82iSfyAyOgBcbWpkWIhZyJxBlnIi3qTFcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cBUVZaGzh3z6xgDrZOYYdwlskv/Mxu98Z5yWInlhtrbDFDJVGyWl8BtKsZOrgwhZW
	 xdk/ZfsAn6IukgoT8FWZ6dVeDkG8nVyX/SJDtmlTXFF+XZtjk+A5PBK3LB3lDq6O5d
	 VjAUYwHLJVyM3diGvI0ju+a/FGqBSPr52nWHTDyGxUJw1jYP2NIaX1fMEXQidM5WYB
	 mTOu/2buwnBtBN96ARNsbqzbg367ioBk75iJcvUddGddzmXrYnJEQK9WB2Wn/fFVwl
	 iASrBehWSEVJIbet5CP2s1JNVovi23JYTEsZnbZHPPh8uWmPl3HFkPfp1zo33qEdoL
	 p0W3fMtycm/wg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dougg@torque.net>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] scsi: scsi_debug: Prevent integer overflow in LBA range checks
Date: Mon,  7 Dec 2026 10:56:44 +0000
Message-ID: <20261207105742.2643076-4-lee@kernel.org>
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

check_device_access_params(), resp_sync_cache(), and resp_pre_fetch()
validate access bounds with lba + count > sdebug_capacity.  When a
command supplies an LBA near ULLONG_MAX with a non-zero block count, the
64-bit addition wraps around and bypasses the capacity check, allowing
subsequent ZBC zone lookups or prefetch operations to index out of
bounds.

Snapshot sdebug_capacity once with READ_ONCE(), check lba against the
snapshot first, and compare the block count against the remaining
capacity without overflowing.

Fixes: c65b1445d153 ("[SCSI] scsi_debug version 1.79")
Closes: https://sashiko.dev/#/bug/linux-d6c43fe4-6c9a-4cef-a177-413c0cda4cd2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/scsi_debug.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index b8a93516dba1..f3a7e56603bc 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -4012,8 +4012,9 @@ static inline int check_device_access_params
 {
 	struct scsi_device *sdp = scp->device;
 	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdp->hostdata;
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 
-	if (lba + num > sdebug_capacity) {
+	if (lba > capacity || num > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
@@ -5924,6 +5925,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 			   struct sdebug_dev_info *devip)
 {
 	int res = 0;
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	u64 lba;
 	u32 num_blocks;
 	u8 *cmd = scp->cmnd;
@@ -5935,7 +5937,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		num_blocks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + num_blocks > sdebug_capacity) {
+	if (lba > capacity || num_blocks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
@@ -5959,6 +5961,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 static int resp_pre_fetch(struct scsi_cmnd *scp,
 			  struct sdebug_dev_info *devip)
 {
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	int res = 0;
 	u64 lba;
 	u64 block, rest = 0;
@@ -5974,7 +5977,7 @@ static int resp_pre_fetch(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		nblks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + nblks > sdebug_capacity) {
+	if (lba > capacity || nblks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
-- 
2.56.1.915.g69d5ec7298-goog

