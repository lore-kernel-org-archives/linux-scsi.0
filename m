Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478726;
	b=5N07XnwoUvQHYDzbfv052l61kmEiO7jCDCcp4TcU42i5uMQIJnddP8mTVJKJ1rHR3YMs
	 XYvdv7G6/Kp8tlO+3/NFjfqfYit8RUh1Dhr2I/KoPinj5CZVS6WBBWbLq5tJXeZUsnqxb
	 zo0hVhRI55BIuK2w2uYrUcUtr8NgkZu566rBkCYnF9Ypy1+jFXczp4ONrOLKQYYxURnH3
	 cEREpQVQH2xo3oILbSB7ZlTU0gOjW0Z0RvnfoEmPWDEIVPnk9pk5P+2II5IkdygqobWGt
	 3AtO7nnUUPOlC2md0jjNL8oOlmsSkuSTJ9VP6eqveRA71Mq7SfO+bDBrd1WnirPPGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478726;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=JGVGuf1qGadkktA1ZI1UKgw7OdHozPvD3J5H4tnqTLk=;
	b=goHgx5Jhl/pUBm2qs0BYzJm7PrPR8NCJj+jImyBtkXu0wbd27y4XNI+TJdKlgW9dbNhd
	 uDoY4RuKMgprYPIibH/w+W050zHQpNX6uorZG/TmOxm1fC8MHcHNQt+DvVRuPxjEiQl0s
	 HxEME49RO+kMm4YuH36wDHvKEkWDyiYbYd6uH9VLfm9lg0ILQDtjSzGZpAsOFD5dz9Gjw
	 n+dZ2+la/kSceefiEW66l6z974GV+0QldVCNb41yIBNdWIXiPlIoE8J5cUgkLCXEW+RE9
	 CY5uOAvSn2gNiq/lDcUYMz8t1CFXsLbnvl7Wdw6xRUbaFCqhoiW0/LPAcI83Zxo55Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aOtPMKJP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0821C606A322;
	Sat,  5 Dec 2026 13:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0821C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aOtPMKJP
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd61a813;
	Sat, 5 Dec 2026 21:52:01 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: john.garry@linux.dev
Cc: yanaijie@huawei.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	wdhh6@aliyun.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: libsas: Fix potential double put when unregistering phys
Date: Sat,  5 Dec 2026 21:52:00 +0800
Message-ID: <20261205135200.2443089-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa24679dbc803a1kunm501eb58a8eb95
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUtNVkoeQ09MHR8aSUgaTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=aOtPMKJPqRz31De9UJojZ0vT6T3/Id4SMCecCRRQ52cy7CZ8xE3LQcvqaz5DOkmn2WTRUkDtoS2qRfIldVZbMQm3ulzhJBVOg7nl3E4K96XHZhPb1K5iFyDtL8pHyKZCatNaRYLa3MkHfOzJ/tUBcVKufNddb+YxZeg/jaO67zk=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=JGVGuf1qGadkktA1ZI1UKgw7OdHozPvD3J5H4tnqTLk=;
	h=date:mime-version:subject:message-id:from;

sas_phy_delete() already removes the registered PHY and drops its
device reference. Calling sas_phy_free() afterwards drops that
reference again and can access the released PHY.

Do not free PHYs again after deleting them.

This issue was found by our static analysis tool under development.

Fixes: 362432e9b9ae ("scsi: libsas: Add rollback handling when an error occurs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/libsas/sas_phy.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/scsi/libsas/sas_phy.c b/drivers/scsi/libsas/sas_phy.c
index 58f08dc2c187..d8a42a0603e9 100644
--- a/drivers/scsi/libsas/sas_phy.c
+++ b/drivers/scsi/libsas/sas_phy.c
@@ -162,7 +162,6 @@ int sas_register_phys(struct sas_ha_struct *sas_ha)
 		struct asd_sas_phy *phy = sas_ha->sas_phy[i];
 
 		sas_phy_delete(phy->phy);
-		sas_phy_free(phy->phy);
 	}
 	return err;
 }
@@ -175,7 +174,6 @@ void sas_unregister_phys(struct sas_ha_struct *sas_ha)
 		struct asd_sas_phy *phy = sas_ha->sas_phy[i];
 
 		sas_phy_delete(phy->phy);
-		sas_phy_free(phy->phy);
 	}
 }
 

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
