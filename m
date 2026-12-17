Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530706;
	b=Civ4/koKdwY2DD0ON81KRtJ2hxpTCRCwENkz6vvuwz/e/M3Stmsf+hHVkngCkwlWgq9Y
	 q+tVbo+kcqPPLZSekr3+ClNFJ5gxMYTI8hps1tB+yaw2t7Vnc+QE4lss137k3FfYotX31
	 wfuBGlvFkxAnvYIp41xgAgM5HuPT6CKiKAgBmdHpcTWYkCrCZ+/Gh6odpCfkiMlgM0Aaz
	 PXZPFZMusgmEmW+tqIYqwtUItl0yKsOU8aFrEQppFUABEoy3cwuAwNyzdOIPX8tHemwre
	 HBx6ATT7uFzgB9R6cIT0a1uxkB4nvKjEZM7+UwO5n/WZtQsvkpL0kbSeku2BaxZB06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LrekBYBWml8WC3hDFb1zPuUipF+lsnvaTcE7PR6GttM=;
	b=fTgSmGDfr8MPJH/UxeGeIi61kH4tPJ+2/GNZNtlofL5NZM60moC+IBbS+IJiBgV2zVYP
	 fD+UFhNNBpmVM28UxUVW20PlQy85N2EzSSDPgbdczk8EJfJDRGV8xIBtRAEALxXcRoqoH
	 UiTgHtS4eWvWQqoZjpYOxJLjPl0AI+wTelOHFsigr2UHwjfnBlJwTPbpWpWWQg007A6YV
	 cyiLGDyt+Z0Mj5d4y/EcumylOdi0ImczDQayBNPjKHe2KV52juRki5zK3f0NbT2SdsVDG
	 skVmxgNiamabPM6j9lLU8ywjL00h907jO0SrXpbKCrhSHTL/aDX5PRAMK9QEN0H07gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyoGu8AS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28737606A68A;
	Thu, 17 Dec 2026 18:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyoGu8AS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C01F1F000DA;
	Thu, 17 Dec 2026 18:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530706;
	bh=LrekBYBWml8WC3hDFb1zPuUipF+lsnvaTcE7PR6GttM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RyoGu8ASgZJykzjCYyxNMwu5W7CPNAlsfJ5hJWw1ZGFOAGUEruP73AhtYrNVJCUMQ
	 Xf/sdokugwMmdwfRZrmi+ymDdACqbhxAG2x9L3nRvDUghflsduv/iLW1Uv/EMG1a+E
	 gvJdAIvLUwA5qOsdZOcIvjVxbiUzAQJihDJNLh7KJtmo+ER4O5lwAjJuSkfmQhM6W9
	 Vsn+1hSrt+r6O/EQokDVlOCERJ4KkT0UxEw23whfx+qpyXjTdNXk0e8ToCJRRthyS1
	 IOlDzSchXBT9FZNKxw2mn8f6D3twKvQ2OKJyzlucquYXPVfWtfj8DmBw1nj/sfQW2Z
	 llBciRfelKfGQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 12/12] scsi: scsi_dh_rdac: Unlink dh_data from controller list on attach failure
Date: Thu, 17 Dec 2026 18:01:53 +0000
Message-ID: <20261217180314.3449707-13-lee@kernel.org>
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

When rdac_bus_attach() fails after initialize_controller() has linked
h->node onto h->ctlr->dh_list via list_add_rcu(), the clean_ctlr error
path drops the controller reference and frees h without removing h->node
or waiting for RCU readers.  If another LUN shares the controller, this
leaves a freed entry on dh_list and causes RCU list corruption and
use-after-free.

Remove h->node with list_del_rcu() under list_lock and call
synchronize_rcu() before freeing h, matching rdac_bus_detach().

Fixes: 1a5dc166cd88 ("scsi_dh_rdac: update 'access_state' field")
Closes: https://sashiko.dev/#/bug/linux-709b6172-2315-42e7-8cf9-d99637d787b8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/device_handler/scsi_dh_rdac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/device_handler/scsi_dh_rdac.c b/drivers/scsi/device_handler/scsi_dh_rdac.c
index 7537862c211b..2f9d906d8254 100644
--- a/drivers/scsi/device_handler/scsi_dh_rdac.c
+++ b/drivers/scsi/device_handler/scsi_dh_rdac.c
@@ -772,8 +772,10 @@ static int rdac_bus_attach(struct scsi_device *sdev)
 
 clean_ctlr:
 	spin_lock(&list_lock);
+	list_del_rcu(&h->node);
 	kref_put(&h->ctlr->kref, release_controller);
 	spin_unlock(&list_lock);
+	synchronize_rcu();
 
 failed:
 	kfree(h);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

