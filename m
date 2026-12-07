Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641142;
	b=2ETxuZ/Jp4ySa5WMPrSnMFqnme+74o47bP5el4imW0d1lBj97UMKM+J93oCguTVMeQM4
	 cBmyw5fUeef2YKYlG50qnPHCN83ksV4ilyO8zPwtDk5pywliI4QPiIu0p0ia41pi8R6/O
	 dI0YHIzywWh0LhCHXvGsaEFysO/fpEQBqDtuUlSUS60JRIPfpRmEoQboNVlEx3MXbdTcm
	 kZIdjzcU1qfU4hxcF3ZJahFBitk1hobraQEmDsWxgh3DozTyIWB6F/Kj93a1orWvRcCon
	 L16tqbF2JPN58sv7FrDEKVzBKIPCWfSgnnjZgIR4MXVY7ohkfWcIra89MkwY+IVkp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dR+jyJiqBtvvQIySlTs5DgP7zvPvazrwzvCTWZcEsPM=;
	b=EWZjTCEodftTC7ApyMgSEUCcSo1WoWJRPmunwiGJK6iSTfvFUY54/lcS2RKTON0E3wqq
	 X/w4o0KFN266zF8RUrFITp6RVGRnMKcrpsl+15uny+uuTcjk/gjpzfvapSm5vlNkvFONf
	 0vqCXRIcHSx68cfb5XtRQlBME8Z3l2dLWHcNxEuhOVRvx66J8m4yziz7vD3X80CBBXreW
	 orCwvPLa7XAEsdxLclYja/xyulloFsysjh8LU9wMJCCWLB0MhG1tXz7n8oydatCbc25ox
	 VGY+gdUNEhQY5+VmV7u/eZvIfCNkXy+urd2iMlr9lJv8R9mkEjeGL/igiri3188LP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XROVgFir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1CD606A68C;
	Mon,  7 Dec 2026 10:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XROVgFir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747921F00A13;
	Mon,  7 Dec 2026 10:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641142;
	bh=dR+jyJiqBtvvQIySlTs5DgP7zvPvazrwzvCTWZcEsPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XROVgFir/Tfl8FO2+/WCIctVguPVtSaxXj2zXhDW7j627g0Zm5JZTZ32Rpc7hahEN
	 QFy3dhJAvl5BH/Sn0tZ/jJzVEFhoXjuTU9GtueV8bURbewxd594nIafGUJCCaFSbsL
	 SPwd5KeSihXCMPFXM9hjRmaS7x7oIP/L28figG7UpRX5uN+pt/WkPCtgUr/FyZj3fu
	 Kt3kYmEgfKgqNG1Yyx03jVBYXYbVQHDlcoRi2zTU5jtn1VlWtxAy8UrTmMhyS3eCyG
	 fIrcqRQIeV6f6h/f+YKBfsRQIuNg9WxQyHWdtLxM0iR6P3d5OrRfgJb/RR/5qosZCn
	 K4loD6GwOyu0Q==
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
Subject: [PATCH 10/10] scsi: scsi_dh_rdac: Unlink dh_data from controller list on attach failure
Date: Mon,  7 Dec 2026 10:56:51 +0000
Message-ID: <20261207105742.2643076-11-lee@kernel.org>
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
index 063140697dda..717c158ae1f2 100644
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
2.56.1.915.g69d5ec7298-goog

