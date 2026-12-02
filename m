Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184904;
	b=TgTavvPwUE1LgfAQsEFYBSgA+JRZSNSon7tS/0+/gh/EYfuhp9Ak1D8NktiN8HOPTgHg
	 cmnjLfNg/SPXE4EEe0JfBmmOPk3L4PBgKjx3Ey04Y3erIlmJxBInZwvcf0YgZc3YtRYwt
	 OebHX9QMFMfFl9duV8vnDr/EnqlgTxm/kc1P70v4LhnqZK3OYOVPyGaJJ5OIxztb+/aau
	 0nrIefchrswpl2nQSr5FfwjyoySnphLYDMc8ABk8B0WCaKbL5CsVkGHcte+EBKSzBca/s
	 lV4oCMoSxBjYw5tJEsk6hc/edB2RmxmIdxutup2hUUrWBwwnCcH3FXkvjoVwYA7Soog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184904;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GGFbSinVSO1XdEY3FhqDiH9vFlIl1z62/r6vud+9ATY=;
	b=HYufDso/cfM577fn1L1LzmCedq0V+n5LQeKIJ8p/dqeKwN3QTLYJ2HmK9JYpW5dj3XsN
	 OWjiKGWqJcoZiDbr3BY6GOxgp9oWwXNo6VoO3OIk6+GjQKneZTAJVoxs4YMUBqdR3WoiR
	 QQg7cwKkmaVBL3Ah/W1di2PkTsWI7+kWbmaKctlsvVfwoofXY0lrX80DPxEglpc4l6Q/a
	 Ht8yWVo2tozrxRWCBTUw2HJa0pB3y68WQ1/mhfM4Mqj+yomeV5RylZz7T0XumTCcLrPQ5
	 ZBMIk/vX9jPICuECCXrnb/xDnoFlxzeMKoDvX4AzKBBokYpmYPAvy57IMKn0N3MUvuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="dJ97r9/p";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D41606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 04:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dJ97r9/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=GG
	FbSinVSO1XdEY3FhqDiH9vFlIl1z62/r6vud+9ATY=; b=dJ97r9/pYH/PnVOaxG
	GVa6ZO0cZZgfWIODmzpQe6f7mxtoNRmj7k40vFeoDlaBIkKUpvMoB7dU2PcoE1+x
	1R4g4gO5GcUlaleSm2VcQQJH2flzuOAYm9HFTdKOFds7Dh0Pov3blC43ob0mtKb6
	DFxYQhWOGgwEEG2JCI8bdOQuc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnIYgZmw9rvpmzJQ--.17412S2;
	Wed, 02 Dec 2026 12:14:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: loberman@redhat.com,
	jmeneghi@redhat.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	fujita.tomonori@lab.ntt.co.jp,
	Kai.Makisara@kolumbus.fi
Cc: linux-scsi@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] scsi: st: Free the reserved page array on probe failure
Date: Wed,  2 Dec 2026 12:14:12 +0800
Message-Id: <20261202041412.4009678-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgCnIYgZmw9rvpmzJQ--.17412S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZrWxWr1fKw48Aw1Dtw43Jrb_yoW3tFg_C3
	9agwn2vw1jkr48JrnIgF4avrZa9an8Wrn29w1YgryfAryUZrsY9Fy7urn8ArW8WaykZa4D
	Gw10vr1Svw1DGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRubyCUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RqL+WsPmxpMYwAA3P

new_tape_buffer() allocates a buffer and page pointers.
However, if subsequent probe setup fails, st_probe()
frees the buffer without freeing pointers, resulting in
a memory leak. Free page pointer array before freeing
the buffer on the probe error path.

Fixes: d0e1ae31be22 ("[SCSI] st: add struct rq_map_data support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/scsi/st.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
index e9d41e3cc2dd..77f4a66af2ec 100644
--- a/drivers/scsi/st.c
+++ b/drivers/scsi/st.c
@@ -4593,6 +4593,7 @@ static int st_probe(struct scsi_device *SDp)
 out_free_tape:
 	kfree(tpnt);
 out_buffer_free:
+	kfree(buffer->reserved_pages);
 	kfree(buffer);
 out:
 	scsi_autopm_put_device(SDp);
-- 
2.25.1

