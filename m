Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983196;
	b=r42MGYLV/9so1OopOShuqaBhboTQ9IAndCHPPRoI/lwHEhbcrwBciI0tnUXyupjEHw8T
	 l73P9BnNgdo9YSHivRuAYazaqSFJc+EimZ3bqCEQey2tYYZB8SCwDiu4Vzp81uD6rmZy0
	 PuLsil4Jvg2RBAfP6j87d+5OLQsJTIXKWTShGFhuUOrhR15m8lyymiuSJsf/SpBv1Yuwb
	 q5QhDfZUCbEOzD9q2Gg9qE+AgP+dgA2UhJjV9L6daogs26Z/IZFduVZnXut83oUSnh0XA
	 1Gyd4onloygK3nQM6MQCUHhN9KdfvO2Cohv5PILK/ONRC1mv2xblndxko4bkE0+q6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
	b=QCb3YGy6Ba2UMeZM8vMteuYc/60SDy6+DKCuDxrclPACGaPc903t+ug0EyVQlWC3xc5X
	 MAuP8yo7ijGNNiXjL7D6HWTezdTzxPDkBpwUxH43aZknfqr5RKoqJtUw0NObVJw997IWV
	 8zMh6t0fmHk8aA9DVkRPuahANOyrMznc3eQpSSS4yPmtzBZ2dRmPUQzgPuPSppSzS6spE
	 yJpi0Pjz9euLf6J64NtQFamk1/msWZjWONffn3RXb4JX8/3OV/NdqLqU0q+NRw3MPBKAl
	 8MlRpvnGOyN8zgwUqAyu34lzwGoH9L08CamHH+ru0rL7UJ0/TSHjWkrmhlrZqwf+Y2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yweNv0Sk;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8963606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8963606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yweNv0Sk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso2207166eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983195; x=1798587995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
        b=yweNv0Skc5XlszaNREOkd/QNbZQXOz6oU8wc6DuNqne1yGe4sv4zY3j7zh7kZ3u+tT
         MurhSTSAZgUklsHiU4Ysi7zIRORW+piWt+tJH3wlYtS+bb2reZDMlmtBeIk1Pa0Tg98N
         U2ELZYftvas43EVGkb8BVV4bZq7EfMzQ8MIgp7Od/lnS905nsU8bqEH+DfPBBoo79Q+h
         bTQOwrC/SHPySlx/gNr7hSyxuPg+myIAEsrCUheA4yfRrG40VFY0iIDZ33v2drqpgSmQ
         +yS45IPX4HTTk0gdojx/40xa4MgAdvijIkPOEZGMVGB/aZDf7G7uHYwGrj7HuzXHcIP2
         ZbUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983195; x=1798587995;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
        b=lQLco/govgIJgQLUFuoh27qYhbViXePPVDy3YEO0pglUUOCIHP596T6wZxqQlOtSFh
         5dVbspqDgRlwKwh/6eIT1e1ZnuilxeZoukeqclbPEYUXd7pxCQN/uQsLDExr4qS0pny9
         FFYQBzmsR1vWZdb2ITyBKCNGwM65zVNC60RqDsnXyZfd13KoAnL2Ux2XHUBwFtXdFcnz
         9I05Fbaru3lCD20PojdmcZjiq5XnT5ngdHGVGYrjoVCnNh2rKXBeCs2pXQehhJug7pe1
         ZiwUvBQnhEEYtiBc9WSOHFhdC7khbb8LSCdAo1NSjIGKYos9PTjOxitfgavPLp/5SHwJ
         DINA==
X-Forwarded-Encrypted: i=1; AL+hErFcLQk85BAyow+Uq4QKGV9kuIY1X9GsppT7rvhoeg/fj7GaMRtmFPv6Z8BNEB5qK+emrHBkzRd6nvHm@vger.kernel.org
X-Gm-Message-State: AB4q+uHkOpblWq4KbaOtF5kbJ+z4bqcT335hB4aC2sp1rKqdTOoOQ3zd
	osqZZ9dWN99ZT1YTvHyBdAQD9yM/FqUDmASTdXtpFClNb7Ft0ZSDfwIF
X-Gm-Gg: AZFdTZdoC3okg5eSgmVQQ08twB/pDuL64TfSJg1OA2A92OE6qtNoo7AvdeRkqLUmNGU
	GSxnR+EwY9sY+7Kx+AdMv2aRLUAoGvL0KjnNvSzXtKBc8GEPGc97QNcvo9puoU0VWTOVjmYoa34
	0Eg9uBtEcBS4rQFy3zPKggQrgAbYU0+gF1zf6jX4J6JB+E/ZLpqlQFSahX2topQnrcMx0j9hlJ5
	sEk5Zp/MTzN+8OUfKL3p3hYWLcZUxv1smNiVpKXUsRkGI8X7tTHCO//7O/oIj3PADtVoIRGtNPJ
	YYaktHDUQgZ8hU5GKToE3HgmPXPO2NdarCwaGxnzdnToGVMRre24NphVDySguc9NCKF8DyfG722
	Dxme1epbxVWG717sHoFL9bR1/WkIQhsn3Qvw5H3xlrV2Jk60+JlJL9mExZC5tAK8SF9jJCwRIiH
	4n3mJttAbYW2o6peoxKX8g535PGgpmaF+PSx3sc/RcM2WcYE15pKy5wSAzOLD5BpqKLvBLDUC9B
	ROGlnojKAlAn4d4tg+bHrGpKuE1Wl3d0LD3aclQATgkJi6+1vOIoutgeSFj5i1Tgalo/8/E0m3z
	Gg8/FnWgUI39wl3fbXmv6JSaNTOSqWAPVgA67kAV7rqTDdMf1jX7uVWSm3GLx7disktk2lHr0rJ
	9/AYZf5VAPKifOcMf2Q==
X-Received: by 2002:a05:7301:1e8a:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38b2787c11fmr5086658eec.31.1797983194612;
        Tue, 22 Dec 2026 15:46:34 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm39562805eec.9.2026.12.22.15.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:34 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Tue, 22 Dec 2026 20:44:24 -0300
Message-ID: <c9e3ead8-5f3c-44ea-aad7-a54ee0913b5c@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
as long as at least eight bytes and a NUL follow the ",i,0x" separator.
It does not look at the ISID itself, so an empty ISID (a NUL right after
the separator) or one that is not twelve hex digits is accepted. The
registration that SPEC_I_PT or REGISTER AND MOVE then creates has
isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
up from the text: zero for an empty ISID, and for other malformed text a
value that no iSCSI session reports.

The field carries the hexadecimal digits converted from the binary iSCSI
initiator session identifier (T10 03-203r2, the TransportID update for
SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
digits is the form that preserves all six bytes, the one in which
lio_sess_get_initiator_sid() reports the ISID of a session and
iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
when identifying a nexus") the only form that can match a session.
Reject any other ISID, so that the command fails with INVALID FIELD IN
PARAMETER LIST as for the other malformed TransportIDs.

The parameter list can change while it is parsed: vhost-scsi maps guest
pages into it. The parser so far returned a pointer into it, lower-cased
the ISID there, and the callers later read it as a C string. Take the
ISID length from the NUL that memchr() finds, decode the twelve digits
once, and return the ISID as text rebuilt from the decoded bytes in a
buffer that the caller provides. The registration code receives the same
lower-case text as before, and the REGISTER AND MOVE ISID no longer
aliases the mapped parameter list. Registrations restored from APTPL
metadata do not go through this parser and are not affected.

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 56 +++++++++----------------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 12 +++---
 3 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..a74add8bc9 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -293,12 +293,13 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 buf_len,
 	u32 *out_tid_len,
 	char **port_nexus_ptr,
+	char *isid_str,
 	char *i_str)
 {
-	char *p;
+	char *p, *end;
 	u32 tid_len;
-	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -372,41 +373,24 @@ static bool iscsi_parse_pr_out_transport_id(
 			return false;
 		}
 		/*
-		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * The ISID is six bytes (RFC 7143) carried as the twelve hex
+		 * digits of its value, ended by the first NUL inside the
+		 * descriptor.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the text.
+		 * The parameter data may change while it is parsed (vhost-scsi
+		 * maps guest memory), so take the length from memchr(), read
+		 * the digits once and hand back text rebuilt from the decoded
+		 * bytes instead of a pointer into the TransportID.
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		end = memchr(p, '\0', buf + tid_len - p);
+		if (!end || end - p != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
-		*port_nexus_ptr = p;
-		/*
-		 * Go ahead and do the lower case conversion of the received
-		 * 12 ASCII characters representing the ISID in the TransportID
-		 * for comparison against the running iSCSI session's ISID from
-		 * iscsi_target.c:lio_sess_get_initiator_sid()
-		 */
-		for (i = 0; i < 12 && p < buf + tid_len; i++) {
-			/*
-			 * The first ISCSI INITIATOR SESSION ID field byte
-			 * containing an ASCII null character terminates the
-			 * ISCSI INITIATOR SESSION ID field without regard for
-			 * the specified length of the iSCSI TransportID or the
-			 * contents of the ADDITIONAL LENGTH field.
-			 */
-			if (*p == '\0')
-				break;
-
-			if (isdigit(*p)) {
-				p++;
-				continue;
-			}
-			*p = tolower(*p);
-			p++;
-		}
+		snprintf(isid_str, PR_REG_ISID_LEN, "%*phN", (int)sizeof(isid), isid);
+		*port_nexus_ptr = isid_str;
 		strscpy(i_str, &buf[4], TRANSPORT_IQN_LEN);
 	} else {
 		*port_nexus_ptr = NULL;
@@ -473,7 +457,7 @@ int target_get_pr_transport_id(struct se_node_acl *nacl,
 
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str)
+		char **port_nexus_ptr, char *isid_str, char *i_str)
 {
 	/*
 	 * The fixed-length SAS/SRP/FCP/SBP TransportIDs are 24 bytes; the iSCSI
@@ -501,7 +485,7 @@ bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		break;
 	case SCSI_PROTOCOL_ISCSI:
 		return iscsi_parse_pr_out_transport_id(tpg, buf, buf_len,
-					out_tid_len, port_nexus_ptr, i_str);
+					out_tid_len, port_nexus_ptr, isid_str, i_str);
 	default:
 		pr_err("Unknown proto_id: 0x%02x\n", tpg->proto_id);
 		return false;
diff --git a/drivers/target/target_core_internal.h b/drivers/target/target_core_internal.h
index f0886ea290..86f8856644 100644
--- a/drivers/target/target_core_internal.h
+++ b/drivers/target/target_core_internal.h
@@ -105,7 +105,7 @@ int	target_get_pr_transport_id(struct se_node_acl *nacl,
 		unsigned char *buf);
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str);
+		char **port_nexus_ptr, char *isid_str, char *i_str);
 
 /* target_core_hba.c */
 struct se_hba *core_alloc_hba(const char *, u32, u32);
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7d024a49ee..187a3e623b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1504,6 +1504,7 @@ core_scsi3_decode_spec_i_port(
 	unsigned char *buf, *ptr, proto_ident;
 	unsigned char i_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN];
+	char isid_str[PR_REG_ISID_LEN];
 	sense_reason_t ret;
 	u32 tpdl, tid_len = 0;
 	u32 dest_rtpi = 0;
@@ -1597,7 +1598,8 @@ core_scsi3_decode_spec_i_port(
 
 			iport_ptr = NULL;
 			tid_found = target_parse_pr_out_transport_id(tmp_tpg,
-					ptr, tpdl, &tid_len, &iport_ptr, i_str);
+					ptr, tpdl, &tid_len, &iport_ptr, isid_str,
+					i_str);
 			if (!tid_found)
 				continue;
 			/*
@@ -3185,6 +3187,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	unsigned char *buf;
 	unsigned char initiator_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN] = { };
+	char isid_str[PR_REG_ISID_LEN];
 	u32 tid_len, tmp_tid_len;
 	int new_reg = 0, type, scope, matching_iname;
 	sense_reason_t ret;
@@ -3311,7 +3314,8 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		goto out;
 	}
 	tid_found = target_parse_pr_out_transport_id(dest_se_tpg,
-			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, initiator_str);
+			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, isid_str,
+			initiator_str);
 	if (!tid_found) {
 		pr_err("SPC-3 PR REGISTER_AND_MOVE: Unable to locate"
 			" initiator_str from Transport ID\n");
@@ -3555,10 +3559,6 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	core_scsi3_update_and_write_aptpl(cmd->se_dev, aptpl);
 
 	core_scsi3_put_pr_reg(dest_pr_reg);
-	/*
-	 * iport_ptr aliases the PR-OUT parameter list mapped above, so the
-	 * buffer is unmapped only here on success (and at out: on error).
-	 */
 	transport_kunmap_data_sg(cmd);
 	return 0;
 out:
-- 
2.55.0

