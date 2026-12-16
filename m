Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437160;
	b=q67DLclxsRAGdzhhBl0tRRjLXXzbQSzNR7bsPaoKWJCWjxJ88826LLBFQIK/KWHUOkfF
	 O1F8DR4cF75AmKL7T6C7xIElQGY9XRd9GhV1s2wxnTGQPkNypMM4v2epZn/YM5SsFZWTA
	 7BVOHGm8xgh/MpNQQZ2tKBTd5sGf0IDUfhqzKavOem9V1X8XNVy9LE0uDhUDLm/ybaTbI
	 jqLS80/dVAdZtMuFnZOCfTWG4PyiEF+k797hV7NIClTwK7LBAF5IJpga/ddjfDB0irlwn
	 F8sEeKVVFWW4ge0A6i0h/dq+UYhTCo76/Mj+0JRC8a7ramdc4rT898FzVxZ1T4950uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
	b=UlezmVnf7LSXpyZFnUBtUhGgRCv6MjQ1w1jYM9H4AVWfLd0d37JBq7UKbYwvmF3At2SG
	 1EOvAvRiCwQxRqyTIYrOzqGAq1tq7WssaJnSm81Mpctf7tUJD2a05fyLER395D/Du3k62
	 c/7nbAeRZBiVciNQhiX0zwJXav9xSJvN0dOT/9euLfuCaPCTvR5C3phUh/rVZhwjwAdih
	 X01yPuZCw9Sqv8HKuLZrrbDtzJL38FCfypz9gVlCW10jLS75WdIlec9Orkg9c0CkG88GY
	 lz0dtS7+ZeGWPJH4kL0lIZQExL53G3NNM9IXFghWzFNKgmxdDMWVbzVaf1Q+z9W49vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882FC606A32D
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2066531c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 08:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437160; x=1798041960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=ufo6gFbFb3qV68Amidju1v3LSHGJrgv57zaTN9ssiUegvAnleFDj3UROFosLvfWoEA
         jMj05b7wq3Fa8oUy7/fL0sVARaEVxwS0YlyxvYu8GrEeP/IrcTE+IGHeHEZpdQr4yYfv
         cHWJGu35xwdbModO/EWT8iDUJ6qDLJj2Q4QzdpPvX+cnKKR7wt0VzRyxEeMGwr7gD6Uz
         RZeQ615rKxU/Lzhnow1++meCyqr562g6jbOu2FLtnj1H/zrsfnkRSr+JmBDhWFZjoD19
         LHuNAESUOYegR5JlI3BoU9edp2ZFoju4dVe/aFW/PeoIpRAgGvdTYn4vWIMBIL8EdezD
         WxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437160; x=1798041960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=nwvzNWTyxGqWareyUuq3fznKk3sPyjni5E/Q4lrcs1A0tnw/5lRZrtK7MRhpg6FMQ6
         LjdKGGAnP6J0L3EfCvcjPnb6vFizCF1WctL2A5nbup6d9Xl1ys21XnI08hVpzHyoGlVb
         mwycG/Ec55FQHjKF4Qf9fno+5oK+bg0hYo52b5wF025MJoVKHuuyPJQjC+IvSDdYDTrd
         3KOIkFsM5X4Jco7tM44OMnqVLScaNojgH7G4wbuEcv5sQdBLcfAv7aopKQmDXGfbgqrU
         +d94zAfdeld29pZ/HL9gEcCYS/jGKGpNWvh1BM43NhIP6bm6XRsnbiBv2frH4dRoBSXU
         TFOQ==
X-Forwarded-Encrypted: i=1; AL+hErGUagh7E8g945D9Qf1j5WtI21HKpC1yv5+tozyUyFUJVkZPEiFSyxxa82NrDH7yw+bovggaxDED1gZ3@vger.kernel.org
X-Gm-Message-State: AB4q+uHrl1zk8YB6eWNd/CzXeTxDwMwgwQ8+PjlchsKVxhznWPNa8ekO
	q/sJrQU4SbQsqmWnHRpljqKSKc1TXGjh5TwtCor3XZ9WuKvSCUswCiHd
X-Gm-Gg: AZFdTZf5kV/k5yBmeQPjbJhL9/GaYupPaf+T4gAih45kEAtHqIKOu4XU+FqAEO42Bwg
	0dAfxGBTooLE8E7yBfKI00xudAEiLLAn8KtyuwJFSe83S5HzXKRr4OxQZAYh18def/LarsBkvjU
	JTkIiDkFhzrKaPGcq7TkOI4A4T3DfMA6E7dMmSovK2hJEaGEBR/0evSDuM//+NeawNT8EeEeYr4
	eUmQLRdbSDxM09gbIoyZgzZ6P1BkujtzEzFCa/dIYebMutzEYqplWZd78RNSNLTLxdudF8LgRKJ
	nM/MjQFCnO2Oe3+59qVhbt3dqPVQaSfPP2rOftv5ny3l0uA1pM8jMk3lfwo0vME8MktgKa+gTgF
	eX75SdAuTI6rF72Y1hEu40UNAzk3TaXjO5xrBddUJCMkRWe6aXjG2rm1j6xrzdoe57omnDgwjTO
	yE2XbdYK6jkvT/rvWfSu63cVQogWmzrgZtafaGTmWsOp8F3zhJ3pww++qgs9vjWAUVwYKu1GZH2
	v8T+/QB7mpxGWISIJHv5ixey+WLbCsxFCtDf7YAGj0IwLbPLJbCLVkCPY3Os2Xdmb0L7yhS8snL
	lal4QoOQ9qFx5DUWynPetExuhJhy/y0ZvLPa95lNe27ot23CPFMRmWbEmukhMlbB1AZgQynpzQL
	IRcber3NqWjp2Y6GFOpwpJmJM2K5y90iAWes=
X-Received: by 2002:a05:7022:b14b:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b858f4cedfmr3142152c88.12.1797437159590;
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 13:05:33 -0300
Message-ID: <20261216160533.26497-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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

target_submit_prep() takes the protection scatterlist from the fabric
without checking it. sbc_dif_generate() and sbc_dif_verify() walk it in
tuples of 8 bytes and assume each entry holds whole tuples, and iblock
expects one tuple per protected block and silently builds a short
integrity payload otherwise. A fabric that forwards untrusted PI
buffers, like vhost-scsi, can make the target core touch memory past the
end of a scatterlist entry.

Once the CDB is parsed and cmd->prot_length is known, reject protection
scatterlists that split a tuple across entries or are shorter than
cmd->prot_length.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: def2b339b422 ("target: Add protection SGLs to target_submit_cmd_map_sgls")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
v2: No changes.

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..42c9a79c2f 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1772,6 +1772,35 @@ int target_init_cmd(struct se_cmd *se_cmd, struct se_session *se_sess,
 }
 EXPORT_SYMBOL_GPL(target_init_cmd);
 
+/*
+ * sbc_dif_*() and the backends handle PI one tuple at a time. Check that a
+ * protection scatterlist from the fabric holds whole tuples and covers
+ * every protected block.
+ */
+static sense_reason_t
+target_check_prot_sgl(struct se_cmd *cmd, struct scatterlist *sgl,
+		      u32 sgl_count)
+{
+	u32 tuple_size = cmd->se_dev->prot_length;
+	struct scatterlist *sg;
+	u64 len = 0;
+	unsigned int i;
+
+	if (cmd->prot_type == TARGET_DIF_TYPE0_PROT || !tuple_size)
+		return 0;
+
+	for_each_sg(sgl, sg, sgl_count, i) {
+		if (sg->length % tuple_size)
+			return TCM_INVALID_CDB_FIELD;
+		len += sg->length;
+	}
+
+	if (len < cmd->prot_length)
+		return TCM_INVALID_CDB_FIELD;
+
+	return 0;
+}
+
 /**
  * target_submit_prep - prepare cmd for submission
  * @se_cmd: command descriptor to prep
@@ -1819,6 +1848,10 @@ int target_submit_prep(struct se_cmd *se_cmd, unsigned char *cdb,
 	 * if present.
 	 */
 	if (sgl_prot_count) {
+		rc = target_check_prot_sgl(se_cmd, sgl_prot, sgl_prot_count);
+		if (rc)
+			goto generic_fail;
+
 		se_cmd->t_prot_sg = sgl_prot;
 		se_cmd->t_prot_nents = sgl_prot_count;
 		se_cmd->se_cmd_flags |= SCF_PASSTHROUGH_PROT_SG_TO_MEM_NOALLOC;
