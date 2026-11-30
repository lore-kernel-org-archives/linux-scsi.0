Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020096;
	b=oGyCV+B+PaabQBEek6FmM5/0prBYXEU132iYFzas1hRvjQJa7n/c9Kam4+z3gdHJDOBh
	 XwlmfSLejcClY8C5NFBoPiBZMo2ytbLZiFKFh85YL37Y2iHjWU0GViJNLeduqir51TSrz
	 P/aOhc4TcvvQJfosbognZa7ZIy5JgN2lvDyOBxu2nONhgmCYPwr+DXXo0+Yia+LMQgPtp
	 SBVW2CqxxzPldlnz1edMGVO3mulFzSnbVZQfF4wjU0NC+qWoKphr5eamz3/XPew8Y4/e4
	 6Un76m3UTOkKz64RX3xm/PVvaPuL817TnWCojQrZjo9sKTjwonVqYoPnEQ/lTwO+bBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
	b=QEnqLgjFlBW7ZQpbgKyj33uU5scTNfN2vyRmKcU3ZjD2TUOCehHxsNOZHuTgyI3rWxeS
	 8C2PhwTZMVjB3WlYLZ48nQRpPBjLr2j/OMu5x+trrPYUSM0e2exqC0oAaNeu1vCGcdslx
	 A1G+Fx8ObtRqcfOBVJbpg2qNSdA9Jflo+ZJh1u6BHbqzqTLDjONC0m3YUy2G3iYDJy5CV
	 wdXfo6abqkdY+6Kq6t9KVJvR+dLhkGshH6EpsqwItkwXHpvFvWKvLXjWUiIhUGzXAUjaS
	 h5BTa+Nh0gy3/zmVPKORMvVjAFqPBuCbNbaIZb8ZkmwXQ1YuXTmyT8pcFghQBlmrtAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o3wAyvXx;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E13606A33B
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E13606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o3wAyvXx
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213fddb596so67495156d6.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 22:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020095; x=1796624895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
        b=o3wAyvXxRbiEE79bZYRrMVfGkUzH1vz82NQi7x6opCIr8VgRmAJYlookUQpTKHWTd+
         4vk++CxvfdozvMxOUaDNlTk4GrTDj7PCqXVszXCB5pnTe5K8pfyQUKd+yjzmlij92/wU
         tMDyzE7pPcvwsN9AqXt5pYJsttU89FKEVn6sxzk/ZaTCLsNfJnnDaT1eafN2hz80BO7w
         /oQQhm5xUkedl5ItCEJbUDjuVGFU+YtFZnV1EjGvtRAnCQrtz5gQkwNhf7QVXKVLBzQQ
         QqMxWrt03uyfYtpdGazCytIsiSSsP5h1LEIV7zYYvJmhOrJs8YTbL5cFV8TSizzcbxQm
         JV4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020095; x=1796624895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
        b=oRMKi+e1HGsTRRseBzsXWrWNlZ/A+6mqY+O9j41j+icld2PkwGro9I48d+YrQ56vYY
         oIX30IiWsylLnVId66gsffCZPDhZmgPizJMB0pJoB2yNq7NJZCkFdJvizibNO0tL+4+e
         xL20bOygUtR8xLAl7TQbdRd9T6T0ExI4dPgRb8XfuYqhfvCOXUozNMCxUwHzNWpsjao7
         +n+oa2DScJB/kESo6t2EtMqokPoLcaX/P6ql7nEPjBpJkwQR3aQGLwYBeoG8wcsI5V5W
         yO+JyWrAZPKvz+IaB738uIVWYXZGl3FQss8gWJFn+WuNekLhEiEuDKGH7o7AYHmEzzkc
         bzMQ==
X-Forwarded-Encrypted: i=1; AL+hErFVPtGIp0oem/kA6lpznlicTc6SEvq8nFrgADtZn+05FxdrkrlU+XKy2MlYc6Ej1ExPK1fZ5o6oagHt@vger.kernel.org
X-Gm-Message-State: APuU4Z/0f75XrrWc+InWbZjs9kOboPUJsLhrN6FgxC4KhhsaaivIvt//
	a4e5MjPoQrc+qSSyTC2n6XZqHX/fVampfuPeaFuLDbyKJwRxSyUI8mZ7tExeC1NOywDnxyJrfJB
	xaHBLtAw=
X-Gm-Gg: AZFdTZffJuELwe/t8r1aBtI04LMuYcUGanX8WH5hm7OEwJCa+RN74+9HBSS41Q9PqAi
	8yajunEli1JrwuvqjEddQBi7fXXgNPT6yCToQnH60+a9C05J3SZVwnkjjwsvhl9LDDdVcGZsS0u
	PpSB5AhT7cpRktSd/GxklZqmU/FsPJdG1gUyuwBZJypdZ/TSA/NuhKM0VbuDAIYiyaCbJqncyIy
	CcMZvLSoLWUyiZGNUwoH0fhaC1+rYN6h1VapwRHuhjwL8CWag7yOY2BAzJpfnNR18LnKw4aHsa0
	0uoK4pdhiXAAO8bcayO319Tz19SMeHqT6iWI9CGtNGSZanMsMQ6i2xXLdOfnsxYo/WfVs9Fwa77
	YPrYciFLcNRlg8rMId3q1/jYZf6p0LXKkBT5GRRiYsOFsJD636nBBGg2eGmRf1Iovb52F1uHakE
	fYMBDDWri5jUgyyqfc7pYjRXl/BSnkt4NZymsUoOZBksaeAmwcxgQYvYtOVm3CqsMuSSi6vomRL
	RSuy7cxoMExD04Ko2MfcB1i0hBWiS981hXDMXJoHtBmITz6y3WR9fyl2zIW22/dqpaib+7PxtHt
	i7zgvWehSGCscfs9370SIup53/Xk5zGMcneuNNKm9bWL7NRz4M6x5OkJulHOooHCDY+ad72CS3v
	3Gjs=
X-Received: by 2002:a05:6214:1311:b0:91c:7b1c:2748 with SMTP id 6a1803df08f44-9213498a6cemr644946676d6.2.1796020095617;
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 3/3] scsi: target: iscsi: Reject Status SNACKs beyond sent StatSNs
Date: Mon, 30 Nov 2026 01:28:12 -0500
Message-ID: <20261130062812.56660-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130062812.56660-1-bugs@stellman-greene.com>
References: <20261130062812.56660-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

iscsit_handle_status_snack() doesn't bound the requested range by the
StatSNs sent on the connection. For each StatSN in the range that it
can't find, it logs "Unable to find StatSN" and moves on. With this
patch reverted from the series, a Status SNACK with BegRun 0 and
RunLength 64 logged 64 of these messages and got no Reject in 6/6 runs.

Save the StatSN at login and reject a range beyond the StatSNs sent
since then with a Protocol Error, using iscsit_add_reject_keep_conn() so
the connection stays up. BegRun 0 with RunLength 0 stays a no-op when
there are no unacknowledged responses. This changes behaviour: an
out-of-range Status SNACK used to be logged and ignored, and now gets a
Reject.

Tested with the whole series on arm64 QEMU/HVF with generic KASAN,
loopback iSCSI, no CHAP and ERL=1, with a 3-second peer timeout. Status
SNACKs with BegRun 0 and RunLength 64, and with BegRun 0 and RunLength
1, each got a reason 0x04 Reject and then a NOP-In for a following
NOP-Out in 10/10 runs, with no "Unable to find StatSN" messages. A
Status SNACK for a sent StatSN still got the SCSI response
retransmitted. With all responses acknowledged and a WRITE pending,
BegRun 0 with RunLength 0 got no reply within 3 seconds, and a following
NOP-Out got a NOP-In.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c       |  2 +-
 drivers/target/iscsi/iscsi_target_erl1.c  | 10 ++++++++++
 drivers/target/iscsi/iscsi_target_erl1.h  |  5 +++--
 drivers/target/iscsi/iscsi_target_login.c |  1 +
 include/target/iscsi/iscsi_target_core.h  |  1 +
 5 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 93670172f4ebc..d32ecb9a8445b 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2555,7 +2555,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 3562e9ad5e4c8..542467dd5960d 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -468,6 +468,7 @@ int iscsit_handle_recovery_datain_or_r2t(
 /* #warning FIXME: Status SNACK needs to be dependent on OPCODE!!! */
 int iscsit_handle_status_snack(
 	struct iscsit_conn *conn,
+	unsigned char *buf,
 	itt_t init_task_tag,
 	u32 targ_xfer_tag,
 	u32 begrun,
@@ -475,8 +476,12 @@ int iscsit_handle_status_snack(
 {
 	struct iscsit_cmd *cmd = NULL;
 	u32 last_statsn;
+	u32 sent, offset;
 	int found_cmd;
 
+	if (!begrun && !runlength && conn->exp_statsn == conn->stat_sn)
+		return 0;
+
 	if (!begrun) {
 		begrun = conn->exp_statsn;
 	} else if (conn->exp_statsn > begrun) {
@@ -486,6 +491,11 @@ int iscsit_handle_status_snack(
 			conn->cid);
 		return 0;
 	}
+	sent = conn->stat_sn - conn->initial_stat_sn;
+	offset = begrun - conn->initial_stat_sn;
+	if (offset >= sent || (runlength && runlength > sent - offset))
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 
 	last_statsn = (!runlength) ? conn->stat_sn : (begrun + runlength);
 
diff --git a/drivers/target/iscsi/iscsi_target_erl1.h b/drivers/target/iscsi/iscsi_target_erl1.h
index 12472eefe5598..81e7f7ad6f93f 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.h
+++ b/drivers/target/iscsi/iscsi_target_erl1.h
@@ -19,8 +19,9 @@ extern int iscsit_create_recovery_datain_values_datasequenceinorder_no(
 			struct iscsit_cmd *, struct iscsi_datain_req *);
 extern int iscsit_handle_recovery_datain_or_r2t(struct iscsit_conn *, unsigned char *,
 			itt_t, u32, u32, u32);
-extern int iscsit_handle_status_snack(struct iscsit_conn *, itt_t, u32,
-			u32, u32);
+int iscsit_handle_status_snack(struct iscsit_conn *conn, unsigned char *buf,
+			       itt_t init_task_tag, u32 targ_xfer_tag,
+			       u32 begrun, u32 runlength);
 extern int iscsit_handle_data_ack(struct iscsit_conn *, u32, u32, u32);
 extern int iscsit_dataout_datapduinorder_no_fbit(struct iscsit_cmd *, struct iscsi_pdu *);
 extern int iscsit_recover_dataout_sequence(struct iscsit_cmd *, u32, u32);
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index c282b6a702968..83e721075f8df 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -177,6 +177,7 @@ static int iscsi_login_set_conn_values(
 	ret = get_random_bytes_wait(&conn->stat_sn, sizeof(u32));
 	if (unlikely(ret))
 		return ret;
+	conn->initial_stat_sn = conn->stat_sn;
 
 	mutex_lock(&auth_id_lock);
 	conn->auth_id		= iscsit_global->auth_id++;
diff --git a/include/target/iscsi/iscsi_target_core.h b/include/target/iscsi/iscsi_target_core.h
index 51ca80abacf7b..db57d88e9e81c 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -531,6 +531,7 @@ struct iscsit_conn {
 	u32			exp_statsn;
 	/* Per connection status sequence number */
 	u32			stat_sn;
+	u32			initial_stat_sn;
 	struct sockaddr_storage login_sockaddr;
 	struct sockaddr_storage local_sockaddr;
 	int			conn_usage_count;
-- 
2.53.0

