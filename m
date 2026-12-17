Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530623;
	b=NnLjDrM87RQthHxNrT/ag6MyaXVhgjYsbZw+ezgkq1hkbSrmHqMflg7cm8CVVd6MM3Cc
	 hg2qVFq4qqmTNI21rApphM9edmbCHTxFgrlLnP4P7Q6JNA1eXUbw3whp0Oaa6RGwaAhH5
	 6ehqxSSbKCe80MW94bJVui8lZNyoyS8RcKvDpHXOPVqtfNAIo/lM35xmj19Pfy20WzM3n
	 P7JO40deybUCxA5SmhYpVqxz75RKsOZpOM/F28R9H89ndBiaRTt0o1flzpUQRlapJZDN3
	 8Ow0jO//EJfIt63/417DQ6YmkuPiJxbBZvtjxsoFMbTQOHyutoDRhHnIqtRREJYXc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c8yiYpw2eYzgxPm8zRmk8HOhchj0uy6K3G19fv1g9TY=;
	b=06gHVgHrZ1zE8hDURdyExwhfkZHbZaJ8P2b/vwQiVoQZJSmUQzWH54DJyEqttm5tVD6u
	 l9vk2jjxinONHKLZ91oFz/c02F0WsHPFP7z62C1yNNf1+poJPI27CLS/hSCJ5XMffkUTD
	 QV6I/VF9CGBRW9g6dIQXpYZMBMFgyAWDkfu91z3nQo0szWJe3TVfzg1G4OGYq3jiI73lT
	 OkWP9WhrkEOUA8HnM5h3X+9r9Wg48T+uhUmxU7u6mXEMnd56F21fBlI4acWJKDlhj13IO
	 GsFTk8Xlq4XQ0ru+TUQWKidWEkK6GodW1KALoxy9Yg0pbnu5gT4nMoG7AZsINnh9PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mhhd7t/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE02606A6B1;
	Thu, 17 Dec 2026 18:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mhhd7t/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527481F000D9;
	Thu, 17 Dec 2026 18:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530622;
	bh=c8yiYpw2eYzgxPm8zRmk8HOhchj0uy6K3G19fv1g9TY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mhhd7t/fFkfELiLQdxYwVheMusLCnyBQT83H7Ot/sbPvcFXz30cQSUb+nqwI+ONLK
	 tgw+PlZrmyMoAjErkXZMZCrmm0BqfOM/Jg/nupRLasPLsunT8GQvPpaoz8VelbAfWD
	 RJGaujOoKpnBfROQ+BL0wvbhhGrlTzfqUpjJ6XFiCK2s+l6zubDqYanYy9r2qDBj5t
	 IyyAyYWTWgjgmWXlm8pSP4yI6pSnCiI9nEEwhOVFTl8jt1ymLmivYLnobGkq0YdCZD
	 Vet6RDdr93myH6GJJ9Ymr0CNk9Wf0URAjKrOLYJsJh/Zm26XliscZ+F31kNTKpV77U
	 shhNd04+0YJdQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dougg@torque.net>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 03/12] scsi: scsi_debug: Prevent integer overflow in LBA range checks
Date: Thu, 17 Dec 2026 18:01:44 +0000
Message-ID: <20261217180314.3449707-4-lee@kernel.org>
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

check_device_access_bounds(), resp_sync_cache(), and resp_pre_fetch()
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

v2 => v3:
 - Adapt check_device_access_bounds() overflow check onto updated patch 1
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/scsi_debug.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index cd15fc6c120d..305a04bba7a4 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -4012,7 +4012,9 @@ static inline int check_device_access_bounds(struct scsi_cmnd *scp,
 					     unsigned long long lba,
 					     unsigned int num, bool write)
 {
-	if (lba + num > sdebug_capacity) {
+	sector_t capacity = READ_ONCE(sdebug_capacity);
+
+	if (lba > capacity || num > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
@@ -5983,6 +5985,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 			   struct sdebug_dev_info *devip)
 {
 	int res = 0;
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	u64 lba;
 	u32 num_blocks;
 	u8 *cmd = scp->cmnd;
@@ -5994,7 +5997,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		num_blocks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + num_blocks > sdebug_capacity) {
+	if (lba > capacity || num_blocks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
@@ -6018,6 +6021,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 static int resp_pre_fetch(struct scsi_cmnd *scp,
 			  struct sdebug_dev_info *devip)
 {
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	int res = 0;
 	u64 lba;
 	u64 block, rest = 0;
@@ -6033,7 +6037,7 @@ static int resp_pre_fetch(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		nblks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + nblks > sdebug_capacity) {
+	if (lba > capacity || nblks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

