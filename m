Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641097;
	b=eW8Sh5D+uxFSsJK2N6aZ2bLPxMj91ucnBt2HCVY9MIpaAFdE1Sn3FGuLwAynuDtKOqjB
	 i+HSXS9qfH5Z0Ycgxj1V3SUtM1I48rBphzxGKK1/azlGkG3OlWg5yIV1xBiU/d1CQVJfM
	 t+0fWnbtKrtMMdadCDMmDGgKK+GGsXKrauSeE83GGCRIX/ymW204MWAJVBPRr8XbqYHSn
	 yipfHUoL1tEEwEQQNDtrdTsR/uZme7yENFAOWCpRLkaLWoTImV3nXWcug1VIBhps2HWKs
	 4WnjLQY6Q+Azt1gqSBnJp7Gl/5kqn+yTazDbE14h9jXij2MxjdiMGs77Dwhirdt/O9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i3IxPyyRmrKQZVqmF87mLr3Yq/DiZVxABqrdW1ixlGA=;
	b=0nEaFKI6ZSJkcR7xkz+XZm/1W7eaqvEElYnHabZPmOVwnHqCt95U93qYCoUl2+tIqEsT
	 nrmqUtSU3oNHOz54UBPz5MwS52fqKxR4r5XRTSIr5FA4vDmqEtEcnhGU3xyu/lpeh8Pyx
	 GiUx0nYXM26KHWjlymnd/OTYoWrS5Baea77dbGKmy1WXt7pWwE1A4mQ2Qs8Muk7O/X7U2
	 56wyo5zQFEKYHWmoo70uIYdYj8LqXbkpLwMptF8tb4DueMtgjIGrFs3drW+kzN8a9h3Yx
	 hMi+jitluSz6ZyEyOd6AmCzeXkYv0RV13UceeDNXm/9uoMeIpZLhRBrcQF33baQYEhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHSHD0C2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58260606A31D;
	Mon,  7 Dec 2026 10:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHSHD0C2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869FE1F00936;
	Mon,  7 Dec 2026 10:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641096;
	bh=i3IxPyyRmrKQZVqmF87mLr3Yq/DiZVxABqrdW1ixlGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CHSHD0C2DgmuHRHP/tL5zhdi1rT6OrCSrhkJ4gfOKwkSldVlD6eTWB0GmnxJj71yG
	 SUzwwMx1ku609tLvfbjFBpSCamACooyQAAAyKu4Tj6y8V8kbBAKTr2xJalEsBEwIjr
	 PqVJvpbzHd6asFhzDpNPvG2YVWDuBsu5ONhmJtapzcp0osjO05ubvQmc8gQeU4lrl3
	 iPy5ovt/bFC/fiVfb356qSpufEwnBgR7LSJL6dTuNDbf93bZOZp2bbjD0jbmxe7BUX
	 A39D+PeLy4tRSagynVI0dC7piu+2znMXKDt8IeFtFH7e2OpYMPd6fRipqKVbTiPNGW
	 xUsw+/VW0GFjA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Bottomley <James.Bottomley@suse.de>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] scsi: scsi_debug: Bound LBA in map_state() to backing store size
Date: Mon,  7 Dec 2026 10:56:45 +0000
Message-ID: <20261207105742.2643076-5-lee@kernel.org>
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

When virtual_gb is configured, sdebug_capacity exceeds
sdebug_store_sectors while sip->map_storep is sized only for
sdebug_store_sectors.  Unlike map_region() and unmap_region(),
map_state() does not check whether lba falls within the backing store,
so GET LBA STATUS commands targeting lba >= sdebug_store_sectors read
past the end of sip->map_storep and underflow *num = end - lba.

Report LBAs at or beyond sdebug_store_sectors as unmapped and clamp the
returned block count to the remaining virtual capacity.

Fixes: 44d9269481bb ("[SCSI] scsi_debug: Thin provisioning support")
Closes: https://sashiko.dev/#/bug/linux-be69a5e8-c8ca-4d89-b06c-a23fccc84744
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/scsi_debug.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index f3a7e56603bc..3cae6175b156 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -4928,6 +4928,14 @@ static unsigned int map_state(struct sdeb_store_info *sip, sector_t lba,
 	unsigned long index;
 	unsigned long next;
 
+	if (lba >= sdebug_store_sectors) {
+		sector_t capacity = READ_ONCE(sdebug_capacity);
+
+		*num = (capacity > lba) ?
+			min_t(sector_t, capacity - lba, U32_MAX) : 0;
+		return 0;
+	}
+
 	index = lba_to_map_index(lba);
 	mapped = test_bit(index, sip->map_storep);
 
-- 
2.56.1.915.g69d5ec7298-goog

