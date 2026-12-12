Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071449;
	b=Dnjv3y/SO+GT1CPnzHtSuauWfto6GZqtsg8n+o1tootti1Shj9T+k1ikk1HVUZRg7d9N
	 PA7eXFqqPk+ZLz8ZWgTGn1CGwkHKQz6No7Ig1E/6/2boQ2REf33sMn3yegqOcHe9LmGJz
	 cytH9HtkgBrtrz8qlg4bYoA9Fgxe54pQSawcHREmiXNA/znAXK3JR4BztgUINyd1MuWKb
	 +SfVtrc/cpcQ2JxR15F+WMX+LzhJmYHG4TkJtauWTCrV3ebzJLi7XoosY6Fpdy/whJcnF
	 WLSrkL0Z/yhdIKAKUn7F0C5wFSm2gT5R70e9bBk0kL7yEPRiZ2nh7uCz6YHc0+ZdQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
	b=ncgRDCauDRnR448c1PRj48y47XiNkXBBu9F+ns4JazZp5X64gk2Ka64VZj6YPH6WXOi0
	 MAmMj7H5iwejX7b8qOwVoL8DtollZd0o8INiB6U7uWAp3Fs0cuPXV2u+A5E3ZCeMRSQ1k
	 W8NlafsuettyngL6RZMida7YxPHMMCFvzGjaxdv5N0IVvaPuCPLp737VeJrn9Qd+ICZlM
	 v7IQo/y1iz2dXPnWL+9GTQiSgD/YdaX20wkVkQPmwIu9pSFXu9kydO8crp2YBfnf1VMJH
	 EQVPhi4BlPqO6dmsHf2qp3TnPRb2Nqo1xDkkzDMAnCTBTPgcokNYpF+wLbbgj0EvrtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02DB606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 10:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso938426b3a.3
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 02:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071448; x=1797676248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=NWMjpgYo+s1LN0RKvslqyk0yqgATusM/RXIn8HuC8jb0PdYjASOzQG/R3A2UhCPVpR
         WWd/JV8WZe/vQZdnzGOXnnSv/hAiNx9DzsmOECbk/B713YV4L3gDUAecobgUKr7S1AZe
         /1aXlQqvkDGKZHuep4B3Mf+H0L4cxcFNf5v6avzTf1IeSF6aT6MQCyIdGXs5P0ZQ/t8z
         Ke/4PBsHARCZc/tMYdCebTULwSAzgzquMhqMxhYApYqnbI3tRc45HqER3kxUlgTrJTZl
         LnJJG5601T6l/zg0g56Xk/fmLuAz3J8VkrHHLpNTBW0WEhMTiCd3sRvWpPxNXvMJaDC5
         E84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071448; x=1797676248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=p2J+b/sAkUPQApudA2sUqxX11jxeFGrG2rZwTrQrphiIRGQp2EUnPP1xjWufwm7onH
         IgpP3qgIDhi5ZR9QZ1oc2qjhMA9aJTR7s53qvo3EntiC5KfbCGmnc+kibJ/SZFHCLwCG
         Zz2V1NbIHndLHA4JHo7V5Cu8nly7O12yAhGvb4DcSOx7Y7tTkZ11ZcB/tB6Vdyr1OwRH
         ZAuWu/I9N3QXFnpu0wZLydjJbM1jcgbzbeV4YdoOcledefGCf9czLMr50wU89C4jklAj
         O4hA9iLrx3LqNZbL4Fti3B7/xeBO+3j95iAftMfxhGhzMiDEVgcGo9Dt0pVbBmsKiSxz
         dJBg==
X-Forwarded-Encrypted: i=1; AL+hErGDdQoOFapimnyCjOlpiwNN3vtQAzxTWc4c0gLYVdVydFAQEUZUI5OOlMXjG5YJzq3BIPPRrl7jBuG/@vger.kernel.org
X-Gm-Message-State: AB4q+uF9HdY6bCSTGCrjsBzTmRyNK9k51rPzLTKozf1FyDmqQGvphAL3
	6YutY7LwtPvvqjaMhtOc0AcC/0R2NI1Rm4gG6QlReaDMGwaFiMX42sI7
X-Gm-Gg: AZFdTZcMcNSvkMBxAFAKkYxOTEn1c6W87w3DYkJ7DfohLUCx4AT2LwByxSHQqRG+rMY
	vpj69OYhzt2igxmhbMjQwA2klN9xYRjGk9hckmWcdC9I3zQO6J93wS4lsCjD+47FdzgiTmh6vVK
	iSVMGTpG9Ecq9j38wXaPxKkM8NhwNhEY6S89LV09RkgE3Q9E1mYLBxEaq9C/VOJL0D91Bjismae
	OImE8leYielUyNLm9ofSaEjRYEvisSpVOjob0S+PiOz9bQs9IDvA1juFQPVFsmw1oHd324W640J
	ITbKPAPueoQ5n9q8zvUc7yuDDBKfyw5eE4LGJze9gSojRj21bDc7v4nYsdVcocAzEu8VBr9ck1b
	nCJNJtLIuZ/DXd3+S4uZoanIA6kj6ONS4Zt2zLOvw6d1uCgSTFnKzKrGjbQQ3zCu+q0O/RFZSmt
	0RnkIoetpKMfU8tSMjJU2TFsTAi2xgw3PO0/5FwbBOSk+BO4Ch9niG+bAUsfvfqkGBZgTtg+zTv
	0yJeUmSgqTirgvsdre9seGOD6Yt2WBud+d6FKyHoXC60t+ygiTQCxby7282l5hb0osDLJtwxrHm
	/5RNo4ygF3r6RpV5VL51oXJOzCInNw==
X-Received: by 2002:a05:6a00:179a:b0:8e0:2018:1480 with SMTP id d2e1a72fcca58-8e98402d1eamr1142503b3a.42.1797071447547;
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm9724b3a.31.2026.12.12.02.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Sagi Grimberg <sagig@mellanox.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: reject undersized passthrough data scatterlists
Date: Sat, 12 Dec 2026 10:30:36 +0000
Message-ID: <20261212103036.13461-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

transport_generic_map_mem_to_cmd() relies on SCF_OVERFLOW_BIT to reject
short fabric buffers. For protected I/O, sbc_check_prot() overwrites
cmd->data_length with the CDB data length before target_cmd_size_check()
runs. A short data SGL can therefore reach the backend and software DIF
processing without the overflow flag being set.

Check that the supplied data SGL covers cmd->data_length before accepting
it. Bound the walk by sgl_count and use the existing failure path for
short lists.

A protected WRITE(10) requesting one 512-byte block with 256-byte and
100-byte data SG entries overruns the second entry:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

Fixes: e2a4f55c6498 ("TARGET/sbc,loopback: Adjust command data length in case pi exists on the wire")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_transport.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index e029b8303aa2..85107acd5f2e 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1678,6 +1678,10 @@ sense_reason_t
 transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		u32 sgl_count, struct scatterlist *sgl_bidi, u32 sgl_bidi_count)
 {
+	struct scatterlist *sg;
+	u32 remaining = cmd->data_length;
+	unsigned int i;
+
 	if (!sgl || !sgl_count)
 		return 0;
 
@@ -1692,6 +1696,15 @@ transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/* CDB parsing may have increased data_length without setting overflow. */
+	for_each_sg(sgl, sg, sgl_count, i) {
+		remaining -= min(remaining, sg->length);
+		if (!remaining)
+			break;
+	}
+	if (remaining)
+		return TCM_INVALID_CDB_FIELD;
+
 	cmd->t_data_sg = sgl;
 	cmd->t_data_nents = sgl_count;
 	cmd->t_bidi_data_sg = sgl_bidi;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

