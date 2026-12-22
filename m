Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934628;
	b=AD+XpBmPOS9FvLvQYF8N/EjZdaiyIYez8aXUdJBddHsu+8RwQ45JGwIq4Uo9EQrYhnjO
	 sQkbUHD6ml7mWpRvqNuNusvovbsTvnTQGY60L1/wgwybPSUbDDiCbilGXKJoIoMxQCQ/2
	 YvRWns3GmXx6Uyz2CmqUF/i9JL/JisbTsU9WNVycEoPViepJJxBjAKZyBKX+9pDOzvtiC
	 fPoH1+YGXDSuYXuhhNAimixRPgAW7jfK3GE1kh05kkqhR7pPwjkeb0fC9le2cQjRzBVM1
	 dWYQwhqf/x0+9JgusCnu/ks3Y0vG6Sxm/ZxGxZnJzRd7JaebQ9UiPEEJlzLtdNQiReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
	b=xwZUbAOfuWy699wSnR4aMzdC6XcQg3RHbrE+LQjm1ZK3AjZGFUyWAkHfEmgo/ov2gtiw
	 QaM/iG/fHUgUMLAnSg4juYvW4WV0XJOS+4HkqTwFLww9NFllkGDtSGxGi5pM12hOIw2vk
	 YeB6cEwj70rWQC5cuhe9jT1p6V07Jz3ggZzCqApiZ/KMTx/T7PQUanZoQBob+IhOVoAEm
	 upUgw/+OAtnFmoWK2n8VXm4fIZAEx8EyUyLkWhxS3wJBoqn71P1Bad8GYhHd/doH28mqJ
	 9aZ9WnlF3JE+mOww6LKawo0/TGNqFDCeySIqLbZ/vZXFBi/VyyVyqR3XtWMl/MOUdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESFFcy0X;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEE4606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 10:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESFFcy0X
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so1343269eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 02:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934627; x=1798539427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
        b=ESFFcy0Xnipyo6+Z85H3l7tqxz8/HB98owzAC6F0eDrdgBB3hd5/83WJLqjo9ZF2P0
         ATHtujDViULl3VodkR1Fj2b1t6vsG1ogxWtC0yfvI47mo1q5TbwPgyGK0duZ3XQ9LDFX
         KVJU2gnYn2EL/i5OU8NJXVrlbLUcZyqkpRC1pRNkTmQDoDUUL1A8RYK1o+0cPRwSv/kh
         VQVPp4n35mZTE9B8Q7Gym0q158DdZN5j9qvbKfzDuCvEUmV2rRQGzkesZ4FvdNJi7Az/
         HlvGnwKKLh+s5Pywg5eE3EWkD8K2ZvaiFsRvJIibVW9U4DFhTWyJilhVJrmrvBPp3N5J
         7d8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934627; x=1798539427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
        b=iRsbWBZHX7Mu63WcFYTZ7eplbDTDmYjLqmImoJzQrnejb7mh71MjJRa7N7MtMEiJ9O
         aLYd9Ig3BZ+wlyyvoMcQVav0xRzQ8M+YwZvL9f/WO3d1+L/UAnLikxCQeQZW/OhGRo2s
         ACft1qDmiEfVy0xYdFwqQPy93aYmwZAwiLwkaoFoBnY78jGdtwkd54xkcZwpOGLk/uPQ
         V7o5tq5b4cfwW9Gb3W8Be1hrhl/p3RF/RjPfyXsTkfpNhGd6IfFSCbI6EK2rSlmmyF1U
         no/66pXj+sZYwbHRN8rJTZhLcIS9hkyS50flz4PpuTwhNnSdPCKKNE08PbVLe1zA54iA
         Ie0A==
X-Gm-Message-State: AB4q+uFi74QdM/+xrVWG8rk+OjtHalTboCH1YxY9czhmLoz8Wjm/QJsB
	9GsHUG7rDZTUS8wcteDAuWBTOjQXfn5XU8OPZGwWhKhErR3Yfnt8l2AT
X-Gm-Gg: AZFdTZf7y/efoaD2MsAYRb5Hm3+glfXtHrge59XneKoyfQqhouMdqWUQvshmmK6R3Ge
	zVRJLqVdQZnwvI0qi63DsVZXglSyg92HtWhwsyfbONVBf9M9V8prI/hA+VFEPLwPiXrW2jrhe+9
	Fl7MiCi0dYRiBNEZMA5c4mJSBN6gCU9ABZtqC9VXjk21/R2De/Aq4sdg5qrQqk3qJcXM0F4CtuR
	5hyYboXkiK5LDYYiY7+EV8G10FYgWX2JTAMmeZKx+nlQsdkFxD6AyyuSe6BqOCb9+zUpdUVIf9Y
	5yM42EtneGAEoG+cq1HALoQsxr1wrbgU1EcnnNmaHpHo0j580VvdsYG487xTqr9bn87Vh9KbuWy
	QRHbK9RMv3Ui8oYNnI+jKcryYumsJzHBJNj5helHn7aN50cmtKAB4KwW8j0cfOlqV37ZO3TCw5F
	M4R7ntMfEUPuxnN5KL1ZRW0EeCvZLVuPgLe52WwjE5oCRt3OZP68DOIpr8bfNGYWTmExr8vz4tp
	n9+iPie7dg/NPtJuemCrE+3cJ+lBManqtscj3tUiM2Hgm3OI66YInOi/R5q0NeriNvXVR9WY3Ad
	3IBa/f7ziGFzL8TLb8q/ET6EnGlUIp1NfxPCkUzRxfKMOinvEuMMNSYIlKe5+488Cq7qWasY4X3
	H7zULtmZcY1hia23Le2cU9qCvZcCJVQU74OpDU4IJjeicfTIKWBMrBMjTyINsFrWFgVaRAYFa0X
	ucKAtCsNKkM+Kes4kzrweSdtq4i9uC/EEREwJd606zlnEoIP5umPNIyN5TIgvghXzP
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr2194468eec.14.1797934627024;
        Tue, 22 Dec 2026 02:17:07 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.17.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:06 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: iscsi: Don't size the iovec array from the EDTL
Date: Tue, 22 Dec 2026 16:01:52 +0545
Message-ID: <20261222101652.24000-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
References: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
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

iscsit_allocate_iovecs() allocates one kvec for every page of the
command's data_length when the SCSI Command PDU arrives. data_length is
the Expected Data Transfer Length from the initiator. If the CDB is not
supported, nothing compares it with the CDB, and CDBs with a 32-bit
allocation length such as REPORT LUNS accept it as it is. With an EDTL
close to 4 GiB the array needs about 16 MiB, kmalloc() refuses it and
warns:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140
  Call trace:
   ___kmalloc_large_node+0x120/0x140
   __kmalloc_noprof+0x338/0x448
   iscsit_get_rx_pdu+0xb60/0x299c
   iscsi_target_rx_thread+0x110/0x260

The target then rejects the PDU and drops the connection. On a system
with panic_on_warn a single PDU from a logged-in initiator crashes it.
The previous patch covers the data buffer that target core allocates
later for the same commands; this one covers the iovec array, which is
allocated first.

The array is only used to map the data segment of one PDU at a time, and
a data segment is never longer than ISCSI_MAX_MAX_RECV_SEG_LEN, the
largest value of the 24-bit DataSegmentLength field. Cap the array at
that many pages, plus one for a segment that starts in the middle of a
page. Commands smaller than that get the same array as
before.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fix and
this changelog.

Fixes: f80e8ed39514 ("iscsi-target: Fix iov_count calculation bug in iscsit_allocate_iovecs")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
 drivers/target/iscsi/iscsi_target.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..b4a54e56ca68 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -980,6 +980,15 @@ static int iscsit_allocate_iovecs(struct iscsit_cmd *cmd)
 {
 	u32 iov_count = max(1UL, DIV_ROUND_UP(cmd->se_cmd.data_length, PAGE_SIZE));
 
+	/*
+	 * The iovecs map the data segment of one PDU at a time, and a data
+	 * segment is at most ISCSI_MAX_MAX_RECV_SEG_LEN bytes long. data_length
+	 * is the initiator's Expected Data Transfer Length and can be just under
+	 * 4 GiB, so don't size the array from it alone. The extra entry is for
+	 * a segment that does not start on a page boundary.
+	 */
+	iov_count = min_t(u32, iov_count,
+			  DIV_ROUND_UP(ISCSI_MAX_MAX_RECV_SEG_LEN, PAGE_SIZE) + 1);
 	iov_count += ISCSI_IOV_DATA_BUFFER;
 	cmd->iov_data = kzalloc_objs(*cmd->iov_data, iov_count);
 	if (!cmd->iov_data)
-- 
2.54.0 (Apple Git-157)

