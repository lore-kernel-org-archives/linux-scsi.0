Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908371;
	b=3MSAGrNEVWSiRu6wexU8k+Zf52bWmV3/LShMX+wGM9MOJH+XIl+15z3nVOj9cadE4AW8
	 buBw/N204nwvav8rJaqyDXXS7JhA2C7ksgRfPedYF6lqKurGJIF2/mzx9MVeZW8iGA9d/
	 ZF+HkujnMZ4SYJi7wSQc+JNScGmqY+Vr03RGR/GFUpaq3Cc4QObpJblUmA1its+PVpI8N
	 ApV4szfObW4tTfW+CymFFpBJ4lxpA++1HVniRNqyQKVpvHdS09OFPCbVzbUOdSI9FaeLk
	 WE5npaNuyWhV2/iPvi2pyJc/c/uEw0z2cZcr8S608s9eKYm5cTXgqkvaK3D/jimhfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y0vuqEHgwzRgbOipHKet9tSwy2q7bjNQY5fQaAAlGGs=;
	b=R+YMr7lSzalHijA6+nikqiF7yp4EqTUKLi6viityPRIomwzE1u/doT28YvBRb/FlmsmT
	 CtfyZLWzndk2VGVk1zXR89iZkr5XekbRJSvsOYKtsLc+T7rU9bNlbAdvi6/lJNQX5RkHr
	 VZYwDRBqbVTGmet6jnbTPI0nd9k0UyUOz5I1cOiGWm0AueQI7KPXXg5XzUOyaCstoKW1Z
	 b6spNigLaoaDWQIzjc2UHxnAf1+rFFZqzHmHC4Bzcdmyk1quC2sXmuGUTa6jrZyQGYzJH
	 K+6q6mCyGosU+4DiG3pDJIWMfsc9CcIBrGSvsqJoKB2JdesjHXuHUS03rZg0XTNkNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsAAuWIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A261606A31A;
	Thu, 10 Dec 2026 13:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsAAuWIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC10B1F00A12;
	Thu, 10 Dec 2026 13:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908371;
	bh=Y0vuqEHgwzRgbOipHKet9tSwy2q7bjNQY5fQaAAlGGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XsAAuWIAULUI7COa5cz3WmNWfDpCRVeFKgI1tZ4XWJSumIpRY55xI2mShOyg5dRy0
	 ZGvVtGxVrT5azxq9g5PbqBDjqyKG4WuuakJ04rCWRroJGoksqyQypjsRVARQ8NUgVS
	 ob27s05Bk7cZBk2ZAj3sDmtyeEudxJ7WvtiQ0weJIwWDJBySlXCqPEzziG1y+UnVyL
	 4UY9Qv6zL8Q6rI3CSmY5Dritt7jYfqkgBSlw+VcjZP3nEeJe8MaKX6c5faiidiZfMd
	 6hqtac9TDvD/19crAW1Ih8HvhTtoj7a16AZLXTG2aR16pq6kycZV11AlRMDbeOcOt6
	 eE3RsLi6LPJQA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dougg@torque.net>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 03/12] scsi: scsi_debug: Prevent integer overflow in LBA range checks
Date: Thu, 10 Dec 2026 13:11:12 +0000
Message-ID: <20261210131226.2354828-4-lee@kernel.org>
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
index 862c043bc2b8..c509b97b25b5 100644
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
@@ -5959,6 +5960,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 			   struct sdebug_dev_info *devip)
 {
 	int res = 0;
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	u64 lba;
 	u32 num_blocks;
 	u8 *cmd = scp->cmnd;
@@ -5970,7 +5972,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		num_blocks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + num_blocks > sdebug_capacity) {
+	if (lba > capacity || num_blocks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
@@ -5994,6 +5996,7 @@ static int resp_sync_cache(struct scsi_cmnd *scp,
 static int resp_pre_fetch(struct scsi_cmnd *scp,
 			  struct sdebug_dev_info *devip)
 {
+	sector_t capacity = READ_ONCE(sdebug_capacity);
 	int res = 0;
 	u64 lba;
 	u64 block, rest = 0;
@@ -6009,7 +6012,7 @@ static int resp_pre_fetch(struct scsi_cmnd *scp,
 		lba = get_unaligned_be64(cmd + 2);
 		nblks = get_unaligned_be32(cmd + 10);
 	}
-	if (lba + nblks > sdebug_capacity) {
+	if (lba > capacity || nblks > capacity - lba) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
 		return check_condition_result;
-- 
2.56.1.987.g2ec0ab4260-goog

