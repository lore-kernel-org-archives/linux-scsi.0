Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908442;
	b=EbW7ojDJDbxpc9UhVb39xRuvDVTG3ONAZLONW62zAGkx95W6RN9qJzR5I6DetCXZT/3T
	 RwL76IdCWxSw3LHZOc3CpGdoL8WeFMPaUO6TmG464C/mMH3m6z3kXcygoYS3wAUUOWeHh
	 os70KKvvubP0K8VaeYmLffY5/bGf1pQ8apDBwrY2am3efNHb3EOH3SZ5kneaNF2W9zU3/
	 IlyNWto6+Y3d6AG/2b7zlvxzlQBGD4dbQKhmdRCt+s0ArFsbpbJZTNUVqsU9umWUWrUyh
	 UFG5xYGMCdFg7KXmmXQQmCDw79SoqfZRDOBbECYBzpk7PLwoP9NKZMbVb7XJ6N+vNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1WLPIF3Zokg+XWs36R2wTbO5xBjYUX/Q3T3EalUdVHw=;
	b=HP7LuyAnSY1m6bMqtjSZ1zAzC++FWx2lXGvkF9xnSFnn+IuqlTebtcAA53Z7ptyMcn98
	 WKsZtoYYWQdZEdQMOq4v6yY51rcvbxuQNFuBYvPuXBUrvpcPBHQgStvg9jHn8KlKESI/I
	 SFf7t5ktiD6w1JOr1J3T/y3IVczSgMyyAjUKz1zUHtkS8schvIxVDGcwIXUDW/qsKJLcK
	 +sEMo6Ve9D//xWJuM17vv+hHmnyKoDnln4+yAeS1/P9teK1403D1AegbdiZjafO+Wh6u7
	 KFteKIVAI2asc9DbHKenupS2Pbivyz2qRAFyCdKaiVsS/5jhA085qOZIEsFCAVPoDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZjCtDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B918606A330;
	Thu, 10 Dec 2026 13:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZjCtDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7921F00A11;
	Thu, 10 Dec 2026 13:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908441;
	bh=1WLPIF3Zokg+XWs36R2wTbO5xBjYUX/Q3T3EalUdVHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPZjCtDsixTIG+QHmLlkzLSFYIvD4k+xCY4crYGQkomxFarbgETs4GAKZd1tp7+/j
	 PXXU26+UQlHbknp+38ejD45634vh94BpRYSIUoCBZcl3DtuUpfc/8FzaWRBbI8gjd4
	 rB6AyS5XZ/PjSzo8I/1XrG3l3fHVMTKm1v5N98tm1x+AV2d/jE+QyRnYOn4mv+HNsO
	 L0LZplk00CsfWf+GgfXsEmhcKF0DxDcSDxPwukUwE3leiqU5eMgDP0MDuyoCQ7zxGR
	 eCG5F9W388L8tGzbvtZJXptMzn5uDxtNkunsq62daTFDAtPLIkK0pgLAHZfxVy1mJq
	 SPNEQ/jED1fIQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 12/12] scsi: scsi_dh_rdac: Unlink dh_data from controller list on attach failure
Date: Thu, 10 Dec 2026 13:11:21 +0000
Message-ID: <20261210131226.2354828-13-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

