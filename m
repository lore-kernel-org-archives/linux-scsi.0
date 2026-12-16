Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401493;
	b=sfitg++QofWB+SMrsuXpdXHL1gPj4C7Fxwue/bSxdjeL89RRQMWRFyN3AGF7DCDGwWFR
	 huAd4Oj7exdaM8DWMeXbPW0wWbXH7eUUU60bbGQSrd146s6s+6H34/zZBAsUvZEGRbNAE
	 oh6KbrEMqVhE4/RtVsY2717ble7SzfuuEhFLQnIU4Q8b2Bi2eYHpcEHz5Xf1PrYlURCLg
	 WsUmBQElVFp2M+977NDYtj8PoemyTO/68atW5fD/pI/ccjdyjv1gt4T3P3omC7QHjy8aH
	 7QfnEyzv0YBm1pwdmZeAqj5UoiHZ8js7nONIV932ooo9nJaJ8IgoHqNQlqPx/vz0tKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
	b=upU9uvXtiqVNlQ1tR4ePuALkIt+GbW24GIf66i4gCjYVv87ooLUI9XQoQcNhoAJxAiDO
	 8wm0Jmc1+zaVyl+6/Vnxcy4duHDH6eFF5DNzAz1jm+K5pF46wKXZcUSfwbWVhZjUDXBzR
	 TDZETAh1SYLXosc0+hZU3HvVhgS9weCZ+yVpl4t5IHK2DNzUm/Vqv6V5GWa5ENUZ1+dba
	 G2T1j47hOxf1DlHmj57Tg9f9R0/z7lvL43eWeLRa6UNyVbo03Z62wzoTtQzhO+vPzOvsc
	 MF10MJiB8BsPHweRuZmrBeblT0XJdPcLV9Q+89Vg2WfIl0Mt7rvKfHKEa5sRfdNQbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OFuOo/Mn";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868A5606A327
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFuOo/Mn
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so2088522c88.0
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 22:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401492; x=1798006292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=OFuOo/MnU7p96MZnvsFlHspgBnF393e/Oopm2t04/BVaQuVv3+npcOkA7mht/Jz1yC
         M/x7v11U7b0kgztAoRRO4xIGx94wn3m5ic8QHEmxKSnCH2HZHsuRKsxGeIGsUyjkxKvQ
         QTSXIYLGC285wQ7GV6LiljIMCx2o/93maQSCA0f3LcBij7a8U2QUwt1TbhFlN6z2XXgh
         UeWtTI3ImUKMK/KtXw9tgzjOkU06PpoNe3JeXEPZ4hcl5J8UNjVq8rW2x3RnffRXE4Nl
         /8TJC7KEfgwJ9euax145Gc4y+3VYsIH5ZZxXC47ctaZsItbG+mgn/M8sn06GMrtMHN8z
         to6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401492; x=1798006292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=GMWTi4b3osvDSnJFKZrw3WggjRmbnvjPYiltHSXeqRpy23oes3JVTulPxQ7G4CVID9
         sDhwo8jrR9KE/E7NAW8OYRx7Ie538CeWl0EJY198p11lmU+27fG7EM+dQ/rETCw2fiV1
         XwX57b7kwB2SCcP35nBq4RB0OV3Pa3U1amySoL6yBEWVkJriSLuiVZwW00xHPSK84glx
         sm3BGDZgNMKnA1BGN7GVDhYfVauKkqWT7/TgFap4DjMLvkmmdQA7/ukX9JkqAft5KVDa
         VOnBrIJARt0yZ4i7ecqk9bdVTXYa7O2erkVqpCJe7hU26azCGtkXlV8iTR7eD4pcpq2Z
         dc6w==
X-Forwarded-Encrypted: i=1; AL+hErFRjXGVrivhspb0UnvPjEoI1ywOQJXIDUZuvSJ2urlF/kJVSNEg0hTtfay56wKgP0fafIsNp9ROa6zF@vger.kernel.org
X-Gm-Message-State: AB4q+uHLAHn2DYmnBShg4uIa4/mvxHfc5R9pxj5dTaaeL+Sp0OQSgEJA
	MNiOzyXLmkL33mQ1DPMehNu0Mz5Wal/WaDTAaNoE3Mqqq0YEL+c/Ld0K
X-Gm-Gg: AZFdTZcHQaYsXtuY6nip5LH2gnMwazBQSXVarZ1HQFHmxC0BeTXTRytBDKDvo3IXZf+
	WJAewxyznEGN1KwS59Qy90liHPxC4By3W/aYF6JwZ/gmHx/OWZ2rftaqByXSHeJPmhh21KfMh6A
	EN5qblMz3PgS37QvFTSMY4Kzo3859x9kHPddBYkUC4+V/EAs5R9EiiNAGu5jDXx18H+gnR4Th3J
	VEb4i7RYVNhqzkQK46yMlzKBq+fDyPHtnuQXY9vrscs23wPDSfUlhVMpzHnMH4dfgyvZ4EnlQEK
	TZ68wUlD49wCWkFyr2ww7C8oJRTVd4kK0kstmKsiOqq+0dUIXfby3U4GfGQfzPebwXRjPwm9r0X
	dTZlDnp4yDFZGYUyz+/kx3da9fDyg5baJ+VjwAsAHhRa7jeT+RXg9mJ/tIiCSABSzfMbiQUfmpr
	4Lq8tgYdLY3NBtjtOUJpPn8Ofol7naOXqN66+AthJszfwofROZkDVHMHoP1sn2wier5O0TajxJu
	eGFcrO58ljhA9K4jEy12gSfKd4iwGwZtgIMAzfjSiqweHMhpquVfJhqVWxo5rrAzQ1OaZH7d3pE
	1BZyripuq222FWi80c5/2RW8TfsCkZYdL9eHaKyuHdvCJUf6311UNbix0iM6FXi0enaLLkDBERd
	u0uhh5A==
X-Received: by 2002:a05:701a:6948:10b0:1b5:f62f:962c with SMTP id a92af1059eb24-1b8ebfe48fdmr1199667c88.5.1797401491597;
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 03:11:03 -0300
Message-ID: <20261216061103.2950294-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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
 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343..42c9a79c2 100644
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
