Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542229;
	b=0FUm+Tjj1f02coC3qncTHXFMX9gmPm7hbuvRhy4X752+/lqtphgKOYLHVlTT5rBtJHhG
	 MIt0ej5bv1W28BPg21iWSsSw3ys/j1JzqfSrxOU0voqMgREq5ciliTMKpkdQvJ1cOCvMo
	 mMcDPTIiv4b4Bj4UVFtG5+wOtd0iHlDBHLc/co2jefo9JDjvVd/zGD8hUBaXoJfgq769B
	 Wr6M5+L0IYyWh5K6DnjpnJuY8MIPKfS1WQc56GBliJnG4BwVViffeFFqzKr5D7ZQA4cC0
	 sdLU5yM4AQ2VlK8CmCRAYRHRZPS+M8DCKEf9sDzNR8qAdgK/oYiN8GVOgkB6+ik2bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542229;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HYygS4zsXTapSJf6TRyIZzajVO4o8lY3MXkSfTWEozc=;
	b=d20tmIwKVw19d6h0LavBGtqYVrpgmoP7sKkAM3w876Td/pRi2NQ6MMKJtKsuDqbwUv30
	 du2jjN69bfXAMkB3b9YuH0sgjRJQgrTcIvWNWDMWS3+vDPYIPs9pR5uTv104qJ+/McI/M
	 PLvolwk5jk9H+c+pON/ErscHcRWAaPADHVdsaF0FMZtsF72kf13RpClbajWykamuk80El
	 lAVjeKnJc2YsqQT5W188Gka74TdXQFaP9D9pT/vHUm3KAxjyk6gEDdHu+WsReu9Yn9/o1
	 mb7ZYk47/DJxlsFeOjI7zYVcSwPH99CrFkaykE05po0c6YyPAZhzNWoqopMzmMwDQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VAxOs22O;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF4606A322;
	Sun,  6 Dec 2026 07:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VAxOs22O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HY
	ygS4zsXTapSJf6TRyIZzajVO4o8lY3MXkSfTWEozc=; b=VAxOs22OjYpkjhpwzV
	A6Wxvtw//9aA8FMQJK0uBA002RtYbHGqp5R8OSe1yzMhj+pwk7ovwx1TRk5DIn0n
	ee9+1F4k4oeRH9xd/k8QPqHvMGUeXieQZccPoHiSS/P2YxcR6sMIj936xW6GHt2a
	1HFqAHChlPTtLVrU1jnraNuSc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqH5DhVrhxbNMQ--.39669S2;
	Sun, 06 Dec 2026 15:30:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Paul Ely <paul.ely@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: lpfc: clear vmp->last_io_time after free_percpu() in lpfc_vmid_get_appid()
Date: Sun,  6 Dec 2026 15:30:00 +0800
Message-ID: <20261206073000.86311-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wBXzqH5DhVrhxbNMQ--.39669S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJryDtw18AFWkJr45JFyxXwb_yoW8GrWrpw
	48K3WUZF4kt3WSk3ZxuFs7JFn0v3yrJrWFkayxt3yruF4xZrWUWrn7A34jvFy5GFs2gr9F
	yrsxW3srWw17JrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jk6p9UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RnhMmsVDvnUiwAA3x

When lpfc_vmid_uvem() or lpfc_vmid_cmd() fails in lpfc_vmid_get_appid(),
the error path marks the slot LPFC_VMID_SLOT_FREE and calls
free_percpu(vmp->last_io_time) without clearing vmp->last_io_time.

When the slot is later reused, if (!vmp->last_io_time) skips
alloc_percpu_gfp() and leaves I/O paths and lpfc_reinit_vmid() writing
to the freed per-CPU pointer, followed by a double free on a subsequent
failure or teardown.

Clear vmp->last_io_time after free_percpu(), matching
lpfc_hbadisc.c.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 33c79741deaf ("scsi: lpfc: vmid: Introduce VMID in I/O path")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/lpfc/lpfc_vmid.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/lpfc/lpfc_vmid.c b/drivers/scsi/lpfc/lpfc_vmid.c
index 14dbfe954..a13e5a07e 100644
--- a/drivers/scsi/lpfc/lpfc_vmid.c
+++ b/drivers/scsi/lpfc/lpfc_vmid.c
@@ -270,6 +270,7 @@ int lpfc_vmid_get_appid(struct lpfc_vport *vport, char *uuid,
 			hash_del(&vmp->hnode);
 			vmp->flag = LPFC_VMID_SLOT_FREE;
 			free_percpu(vmp->last_io_time);
+			vmp->last_io_time = NULL;
 			write_unlock(&vport->vmid_lock);
 			return -EIO;
 		}

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

