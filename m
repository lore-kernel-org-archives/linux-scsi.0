Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908377;
	b=xoeAhkXeMsLs+Whw29YOR+zjkiCKg4Y14onNviCwzqn/DdO4QM0dsIm6ZAZ2jdQwIw2q
	 QdF/2xeB414fxHxVWwFQJqf62Jnj/3Wy+YUROSqGlvYOFuNsMV85xDOkBB8ZDcO3HXlRb
	 xU4EsosfbLATW2YWAd7P4NRsZJ5OaNydCllV6cIR49Cm4YLGI2WJoEKtsqlJX2gqKa6Ds
	 LTT7Ja+vM9tApx8L4Wu7GvHYUS5nzWRgVkpRnrC6kNg/kdHTgkL1XefDrTTnlT+5V0JPg
	 VrWqylq3R9ch1uXWfJCxLk74+CMAsLeTKKvw4SfswD85YRF0mC3eYspQYL4Igh+d5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eEzWlRGkz4L8QAx4/WVUC271acGsAnx3Ki+HyPU4XfE=;
	b=zywTJ+2HtrhDvCHWthnZG2oQHpeibaQbrfZcXg/mTwdu9In91MhSLYsE5Pcq9Ao5bc6Z
	 jPaP8J5oIubrMi92soy0lSUUzELQV46LAB1+ZSx+vK+IABGkEmDOM7ZR0QshvIwiBstfC
	 4j6uTJEZXHmfgkbfb11zs92jOeRLFuHkFXVYQ3XNNSv1CAiNrpaHSSF82c/VswzgApIzN
	 IOpSiy3HBYa/1u77wXd+XqURZuF9V3TCGqvEHhwXFjtX55lJ0AsuvmzQaedl5XcrPu0cQ
	 VJN775rRE12OEPJ1caB+T93aU9aQ97AsqryEzVPLSup/j/C8rlQy48HWT/J/ZbbqKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtRCuEIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A95606A31A;
	Thu, 10 Dec 2026 13:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtRCuEIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605641F00A06;
	Thu, 10 Dec 2026 13:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908377;
	bh=eEzWlRGkz4L8QAx4/WVUC271acGsAnx3Ki+HyPU4XfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LtRCuEInW4PXLHhoAEeKZudkh/flUHyEAEnRdS+xruT/fPVQBrHpOTT1KoqLKwhqj
	 kkLg4Z6j8j7iULo4wC2aroYTZ6BjKjIsjN2sdiHX7fCzFKkAVahQjoYX5A1U6Pw8TC
	 WEPjwqdYGtaY4XoZqbjbyH++6KGYlZGC39Mvje7yeKee3yIG8NSWDl3G8oskYrm8up
	 UdVQaykt2kNCc6VQb4xTZ/FmGuzil+okWuicbiHUkRKfBPTLn4jeSKaTvZ5Lco8/OI
	 tAy7CpkBGR+rlLFFJtV1hK50xmRxAawb524MUky5PpTN/sZruBGEeA5MbLusXQzxKV
	 RdrcGhAa3eByw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Bottomley <James.Bottomley@suse.de>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 04/12] scsi: scsi_debug: Bound LBA in map_state() to backing store size
Date: Thu, 10 Dec 2026 13:11:13 +0000
Message-ID: <20261210131226.2354828-5-lee@kernel.org>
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
index c509b97b25b5..3336f80d0603 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -4954,6 +4954,14 @@ static unsigned int map_state(struct sdeb_store_info *sip, sector_t lba,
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
2.56.1.987.g2ec0ab4260-goog

