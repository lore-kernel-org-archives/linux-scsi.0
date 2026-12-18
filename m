Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595442;
	b=q2zchVTbQz8PU1sTwnLjymsWfnfkWDZ4h3u4OZ0GSg1U0NdqHwisaCrikXfeU27EcUX8
	 CsUa+5usgscaWwxe2drahCqibObuJO/xY8XyD6PKLXv2np5PvVr769ed/wdlgFfRomZFS
	 WKR7Tnu8EukXganNC6kTj7hqPNVqUSbNaD0bA98dJo5cb1xfGunRjjC56fiqHDLkalfgp
	 pQ3suInHXR7hDi+btnULIoMRyLvumFOLY0EBJlhSNWaJBGp05eafRFkFCXV+jpPDEDUUY
	 3KuFnkqZ3L6DOlaoF/YMO0WsWIWRA6J4SqUZQHx4euvx8od61CNLLLW7B51UnDwD0tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
	b=CEbfrNVTbHJ4pmEa3XgZZyIPqzncpxxjUrjVo4ST3C5OwyJ540OabxuMiJh9itD8y5Z4
	 FJaENqyrdDLphBAp0IK7+o5ftgNALm8J9LzaHM5+s5M9hhhEXZsEu1YTv/GTVa/y9OeNN
	 DN8v9mq/fH1kzmI/ZJ89ShYYPw+P7ZuRY//3LpYTffSnY5DbFyYaYe04UU47hyzaoOAwe
	 SNqbJbu86Jda+fKjbWVz9n+iR9k2bgOrjkHnvsjpkwQrgyCoJ0wcXP1R/lsRbrQ0GzrJL
	 8eoddOtzWoadoPZaZWaAW+xeoUB023fYthf0bRjE5thyFpg/VA2ihCBQwTSm1sNeakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/5kMFMU";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8E6606A333
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/5kMFMU
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so811822b3a.2
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 04:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595441; x=1798200241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
        b=q/5kMFMUDx2iUntxJu4PYQc05rOUn+csY5N0zUl9bz/vIndQ4bImH9UUVJ7/Mv1j/j
         MUwWhOkb6oV6Mq29iQybmRbfAHTWv2BQqzDAM+P2e1uMMZhI9HCTbmts93NAmXxidryB
         g5GHwdWCQKw+TsEI3Y1a3jlU8a6jxXm1GHUf2n7Ri3R140AvuDw47o/v6MobJLn7BCrj
         u6DocnlF6yI4DHCecdd8PLngHUUbkoDeDrJ0CqIypVwzQ35+SyOegPX2/9e9pfgv+ZYd
         ddBsbXiFTj46KZrngmBN206GhjzdrejiWMF43swJmHoElIyXDffDtx1gkVB4PLOn/L8/
         Ke7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595441; x=1798200241;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
        b=CVyMAxzWKOYVgR+x/qaYj1OfvcdCv8VC3cMvLqStE4aGSYEekDHrAyGcgzVemH9PPA
         vX1E4YiIiVWPAeILzctCRhqJKgukeuv+R3/1mqkVCYnL4xvTArWPsxUR5lOcRDW7fkF6
         fT+KwezcVgn0y1VDSJ0Fs3AOaE0WPSNQ+KAE4UwpOdEa/ecZBs9VNXtDaMujf9Z/ZVOk
         6D/pBY9NRu9xf9PxMCRd9nq3t5P3fKXN3RrgaSikswxJ79GKtPgLaJWeAMqJOS3sbIPp
         04cOhfEi1Ow3IaPTGiKblXYkSu8HsjtF3TnEVtI2Zq4Yxtgac9d5Qt/Tx7Va6/sWI3aS
         nr3Q==
X-Gm-Message-State: AB4q+uEKatwa9/UR2rtMvE6FvGrTjPEbUuLAp2TxM6I173C357HvKVqf
	wfNGGw5FBhdktqltzIzjaEouyVZIYaZn4zbQcsKr9gfWeZYEY/M6djZ5
X-Gm-Gg: AZFdTZcZ4dm+tOSFWULMBD8y1n/67cDahqNlWpHz5S5gP7ACpYfCtrUk1HbC9A4aCUK
	MYOuOTRBIHmtbf9tWeEUOeUTOOJ/i5FjADfGKztk2fJGiEBfCZ3a23356TSt16zNMQittn3xV0J
	QPIljYfQh4UPRkUIgaGeWVfXIRIre72Y8QoBXhGv6GejPfSpWDAFlVoUDxQDzXGMUKx2vnIebzP
	yJn+X+sm8FD8WsMy/W/JUDgB/eqHAYwcwyLZdS2s0yLh+0qRDiCdp/YbB29Ex53TTw5OBvhEBSP
	/UYqRJ+SPjwhQVOG+EAYU6zWXEvNvV+qBi4I/aIAeLPIyW9BfQeWw2oRtjN7rhqN802mo+gP0yE
	XwjfLnldxcWf8zR4yi6EilKc8GCUKxksfWgMSuZtDIZUhj3i3oAPBSNXcnEjkS7rWifr6hHisZw
	nzRo6AHrLvj6FBXkFz1JGrI/mSMHoQIiXE4Wzol2QEyqo+zQz8/DVIlF0u0pxjx2SDmQ63GgRLu
	7asPvRed4fLa6a/uiLLyv8A7B9wlMnnAAsw4FJaKPdx/UPjXT1YgrLIBjpdICnwQ0JyYDcZO3Fo
	DnS5FjmMgv6YHJIBpyJtAowUnsHgar9sS2AmWTacTThCR0w/FcOVDGi9F2+nU363AOXj7ZxxKjp
	DAGgX+FMX7v3qvuZwxqBefw3E+e5QBV641rLtQgtV/AaVV1R9QF9ZZTvgxcdafYfn4bNqLLXlDP
	RkSaRJ7F5P1t4eW5qUpmJkPov7HDcP5tGfX8y2GtOhwULgcOfZMBj1IqYGsbcNNzgP
X-Received: by 2002:a05:6a00:188c:b0:8e0:caa1:f44a with SMTP id d2e1a72fcca58-8f210f0c4e1mr4276916b3a.60.1797595441413;
        Fri, 18 Dec 2026 04:04:01 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm10784275b3a.33.2026.12.18.04.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:04:01 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Reject a data buffer with no data direction
Date: Fri, 18 Dec 2026 23:03:54 +1100
Message-ID: <20261218120354.45167-1-sujaltuladhar1231@gmail.com>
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

tcm_qla2xxx, tcm_fc and efct pass a command whose FCP_CMND has neither
RDDATA nor WRDATA set on as DMA_NONE, with FCP_DL as its data length.
efct also passes DMA_BIDIRECTIONAL when both are set. xen-scsiback takes
the direction from the guest, which can be either of these as well, and
uses the guest's pages as the buffer. The target core then allocates a
buffer for the command, or uses the one it was given, and executes it.

The fileio and ramdisk backends write the buffer for every direction
other than DMA_FROM_DEVICE. A READ(16) with no direction therefore
writes to the LUN instead of reading from it. transport_lookup_cmd_lun()
applies write protection only to DMA_TO_DEVICE, and so does the WRITE
EXCLUSIVE check in core_scsi3_pr_seq_non_holder(). Such a command can
therefore write to a LUN mapped with write_protect=1, and an
unregistered initiator can write to a LUN that another initiator holds
a WRITE EXCLUSIVE reservation on.

On FC no data is transferred, so what gets written is whatever was left
in the pages target_alloc_sgl() allocated. Unless init_on_alloc is set,
these are not zeroed for a data CDB, and the initiator can read them
back with a normal READ. With xen-scsiback the guest chooses the data
that is written.

iscsi-target already refuses a command that has a length but neither
the read nor the write bit set. Fail such commands for all fabrics in
target_cmd_parse_cdb(), after the CDB has been parsed and data_length
is final.

The problem was found with Claude, an AI coding assistant, while
looking into a review comment on an EXTENDED COPY patch. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) with fileio, ramdisk and iblock
backstores. I don't have FC hardware or a Xen setup, so I changed
iscsi-target to pass a command with neither the read nor the write bit
set on as DMA_NONE, as tcm_qla2xxx and tcm_fc do (test-only change).
Without this patch, READ(16) and WRITE(16) sent that way overwrote
blocks on fileio and ramdisk LUNs, also on LUNs mapped with
write_protect=1 and on a LUN reserved WRITE EXCLUSIVE by another
initiator. What was written was data left in the pages by earlier
commands, or zeros. In one run on a one-CPU VM it also included kernel
addresses. iblock LUNs were not changed. With the patch these commands
fail with INVALID FIELD IN COMMAND IU and the data is unchanged. A
command without data, such as TEST UNIT READY, that comes with a length
but no direction now fails as well, as it already does on iSCSI. Normal
I/O, WRITE SAME, COMPARE AND WRITE and EXTENDED COPY still work. I can
send the reproducer off-list.

This came up while reworking "scsi: target: xcopy: Honour write
protection of the destination LUN":
https://lore.kernel.org/r/20261217013904.30066-3-sujaltuladhar1231@gmail.com

 drivers/target/target_core_transport.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343bb6..bf8bc456f10a 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1605,6 +1605,15 @@ target_cmd_parse_cdb(struct se_cmd *cmd)
 	if (ret)
 		return ret;
 
+	/*
+	 * A buffer must be data-in or data-out. The fileio and ramdisk
+	 * backends write it for any other direction, and the write protection
+	 * check in transport_lookup_cmd_lun() only looks at DMA_TO_DEVICE.
+	 */
+	if (cmd->data_length && cmd->data_direction != DMA_TO_DEVICE &&
+	    cmd->data_direction != DMA_FROM_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	ret = transport_check_alloc_task_attr(cmd);
 	if (ret)
 		return ret;
-- 
2.54.0 (Apple Git-157)

