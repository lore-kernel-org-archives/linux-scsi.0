Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530630;
	b=JDNVMwHyi0PcqrP+8UnCBQIeam+EWrKMk8libtZxaEkvFNAG+MnNAJlfwJ6aPvL/xgM0
	 z3voru6OWiQaKdw/rUI66kQheMzAdqowmf39zaEwaqPX3wEI7EizDo621UovtCeF0+x1L
	 TAgFpSwz0GJyP90EaUm5seYzgnjTKjaNMEn5hU7mQn15Ymd8gFhHOtXC24qDOG0L3b9pJ
	 n7E9qYM58vrpRVdCr6/R/xPwF4ZtD1A/DxsGHhnW1GPJnCcK08L9JNLtIYejFuSgb/lLC
	 DaNxk47p6OlJ5hpXdd31SsPAFyjQ25TytRrM0yWx7yjPQ3RTEU5FZC9Q8zuA9ZYGiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s48BGfLPSoh90vJhKNT+hXCrIZQ1MxxSYm4lNcnbZD0=;
	b=jB6FvrPVZ/yOi1rfqRzGHfzZfP19+WK66/6tsubWFqcpYSsiEuJhdVUCgoQAtYmkq/Mk
	 Hx/bz1Ghr2/0YfrSmJXZqjQ1z/i7wAlgyimmu8w0od06K765ZJrx6WdXMnsI1VlThOgrW
	 TqPaH+JOe2n1pa5FufawnOT/tmoCySfEGYkv3nFKrrSYtgRk4/y/bKGQET8DVwOXSojGY
	 zrOS4PJ16dGeICkmG+ERMJZkaNdhvAH0eUMlZwMtbENMyKsD17VTFOscLauEo+UNOKhRS
	 AQMCSv1dZgBuB3iv2RnM+6fyll8XxCL0PrsomSdrAUL328a2w2qyArFPKRQudoI0GAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhTIPY2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFC6606A6BD;
	Thu, 17 Dec 2026 18:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhTIPY2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7CD1F000DA;
	Thu, 17 Dec 2026 18:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530630;
	bh=s48BGfLPSoh90vJhKNT+hXCrIZQ1MxxSYm4lNcnbZD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KhTIPY2WXJQlkD0UrhNY/5qgBTd8uM4Lz4wAjqYG1QI0BczWZrhNqP8+pbVkLxEtO
	 s0IuuDmqBlwAKsM22raSgbDNPw5bE40E20Q9MJup5JM62Yu0UZYRzweinRK1r9kuHn
	 W3MoLrdx25EQ1TTy0BWdwpm+xoElUKMISXPMtAL+RytLFMh6HKBrf+2D/zaFPK4/YY
	 mGWJEcPqRuTknXhDQp0GTvTm3pwORZA8pfCrJSHHTFqCKa25tq/7Dy4t92txIP6nny
	 7lsS/VA3LGSVd20lTY8yAgknAT/+UTT0J+nHjlIXoe0R0wYJAsAiqiPirkFRhUp+Ra
	 5dfy02OaYbzEQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Bottomley <James.Bottomley@suse.de>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 04/12] scsi: scsi_debug: Bound LBA in map_state() to backing store size
Date: Thu, 17 Dec 2026 18:01:45 +0000
Message-ID: <20261217180314.3449707-5-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/scsi_debug.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 305a04bba7a4..015c236768e7 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -4969,6 +4969,14 @@ static unsigned int map_state(struct sdeb_store_info *sip, sector_t lba,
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
2.98.0.rc1.278.g4ba0cf19fe-goog

