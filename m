Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584185;
	b=fc9N5yvvbYMhswQCAhx+2PaBNG1kv/keLLL4DuQBWvaKOKL9XXQEbuSi7u7xSqUqRUNz
	 E2WojBy96/uy6saxW7uuC+WD9Nt93YTr0kDN1c339DsfoJAfrcNCmG+Sqlk3+aVza8hm5
	 oNbRJdawZzObMb2Qk4CHoXgKG6QqwmxhsuQTl4+Yx+Vf3GNdKbfCuZCVlwGqnYAqNgmU+
	 5EHC+fZJbYO/1wUmj7vTOh8xK6sYbXAtbXGxyFksldloiM7ThKeTlFEDQ8vIkEMc9jYZ6
	 7B7AcM0pMbpZ1qepLw5CR4neN63RzEBSnrDQXoEVbHjSoutb1D7SxM+lrDckd4TxHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
	b=taXaisYQyWvVFDeC6uaMP8N1mERIy0w4ggGtMcCj53HFtYRB6zttE4KFBfBqgBUBHiBY
	 YgWPxNQYsoQh5CV+GVXpOOqRsXmWqEWeU2Q3UM6tVsvWcDl7ltHISuTn2FWAev87XrrCU
	 VI8R2qnU83qDLsHKwZ9xTAmnVs0PNRINTKSFZUJBHQOLfWeOhx8GtEbj0cNTT4/+PIruv
	 6usnHr86bW9sKNi6HO4K6/NhwyeurwlOk2jC4xWqPCGn5A8Z1D2kWvdso8NbUYvwfweQ7
	 OYQTjuDAuA93PgpzmjJG2xeQfSUVDsZwbXwRYIRyC9i6vWHwF2EciImnFzv7vaqLmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jU70U9tc;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79E5606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 08:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79E5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jU70U9tc
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so1554700c88.1
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 00:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584184; x=1798188984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
        b=jU70U9tcyzhDiIJKLACVvnoehjKbEwHoliuar0BxlcNlB8+OlCmfLz5mWnc5vuruhp
         zS2EFChwAEMjpnrHFRASjNJKPKhfESgqDTN8asaHsMW023fo3foM46kbyhFmzQ6RGe92
         lORYFcrvL87n836e3LnxxCqEicyqlXK21gqPEorEHCKTPfL5334XCSN9EwEUcVUTBnr4
         J41Y2vJrlFHexxaxGfOe9ZqYBNUA/1ixVHJFPafpztDuEGSQchsP0OKT8xTPN53TrO0J
         QCTxVbwsOU65ZEYJOC0ljEfc8sX/vlF/Tf21yNgGozeoPPeonlkUNU/uOLwbRSkiKZHP
         1GEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584184; x=1798188984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
        b=kzjdOMGVg21s+5aQGPznhcLrKhbKXCnFm4pKVevYbY2OImXyoposNABCUZaQYNac2s
         WFkEQT1epqdUUSx8+6y5jxmTf1mdi+dQY75I37hn2chWxTw5U6L+jVDwXw+TPwlfqSyp
         536DzcvwfB5HV6jw87cUX9SRexQwEj1vTyBTMN02ri1mvxSdJRtTB/0jWfLkzRg+/Ggi
         AkQbugNaWVf6Tc/UVIYRyrE4SPFs70l82X5798T4utOtiPlWgwNDwus9IEn4EIjRZ+3l
         bPVf+XNYGQwrh706GWVNTcRPV56mDW+dv7hMiWbAjhW9wAw5xH12Q/VJJIHbuAwSmz0k
         SsCw==
X-Forwarded-Encrypted: i=1; AL+hErHQaJc9Hm4i8KKUOl7YV8hg2xJe6mruKj5JMplCE1j0hFqwp5DnhMqPkgeqe9M6sw4Mypm+xsKxLKYW@vger.kernel.org
X-Gm-Message-State: AB4q+uFU+YBUVOeHGRKVbRR2zt+ZEHcufyV+Mhtsd8bqAOe4w+o/NAXG
	TGTZpVZcPO5aOii/qjaUS6lYYRlrxiEdbED7W2qyJjdjlv8xk118+/GV
X-Gm-Gg: AZFdTZf+Bt1T4nHb0SlFWpMed5win9g9AM/rrpErIctMvGPVN0CLvtb7wRRoD1JgUSQ
	tRs7981eVFtgLghCi92Vs7tobBsML3Nl6UWjsKzYi+Z0tURVvxab6erlp+nNMAn+wie2O0c8fAo
	qLRumXIHZv1IUHcu7PolvhsNF3S5t5B1otK6xwI/ZFeshLirXPYa730f12EBFuhkfSmW8N3oaPj
	wWZEr9XXlQUIT4YGQHSDgQNSeeoyQUiIpxJ98qPb4Nnq24nnxz3rRsA0LswHkT1nEQvJxOEHrP7
	LwyBnq7glmwks/U1tEUYSfYDEsMkexRdlDaBf29O16wUoBf0vR7pkczbRdVJM1WmTQLvkDKtFEH
	Dag8ZLYnLbgbrLL4PQKowQh+3L7HXKlQK9ZM0U1A51WYiRrmwlqIvfhr2KX0ineEgS7R8Ufsq3J
	RRpOo6V7TNJnxobJullIFC3GapQSPIWrzuOkSePpS4m1PWNypTlIIrVPddNq0/xaRNlHkRnR/Gp
	igWO8eyQW4qXFGpqskZH980Y+cMXGD7pCwPH76fJkLlPOVUtbQAbMqGBwuFhoIiMZlol7Yq3PT8
	/uh3CCC95ZPyXw/WCXgnoIQZFs5azHrVN0bBstIPExkWYw==
X-Received: by 2002:a05:701a:814a:20b0:1b7:7922:68b6 with SMTP id a92af1059eb24-1bc038ef9dfmr4000375c88.2.1797584183733;
        Fri, 18 Dec 2026 00:56:23 -0800 (PST)
Received: from jm-X870 ([2001:e60:317c:a815:aa44:709b:ef7c:4a8f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm23928307c88.6.2026.12.18.00.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:23 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: lsf-pc@lists.linux-foundation.org
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@iokpp.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and SCSI boundaries
Date: Fri, 18 Dec 2026 17:56:17 +0900
Message-ID: <20261218085617.1492482-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.55.0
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

Hi all,

Andreas and I would like to propose a Storage session on the subsystem
boundaries of the Linux UFS driver.

The current UFS driver uses the SCSI mid-layer for normal I/O and parts of
error handling and power management. At the same time, ufshcd directly
manages UFSHCI queues, UFS task management, device commands, the UniPro link,
controller errors, and much of the device and platform lifecycle.

Our initial RUFS RFC [1] explored a different boundary: a UFS host driver
connected directly to blk-mq, while retaining the SCSI command, status, and
sense semantics required by the UFS specification. The review asked whether
this is a real architectural improvement or merely a second implementation
of parts of SCSI.

The RFC did not establish a UFS feature that requires a separate driver, and
we no longer use that claim as our rationale. This proposal is not motivated
by non-standard data commands or bypassing the standards process. Our narrower
motivation is that UFS error-handling and power-management policy is split
between the SCSI mid-layer and ufshcd. Their interaction has repeatedly
required deadlock and ordering fixes. For example:

- 88b099006d83 [2] reverted running UFS recovery as the SCSI
  eh_strategy_handler. SCSI EH blocked the PM requests on which UFS recovery
  was waiting, and the handler also left shost->eh_cmd_q unprocessed.

- 7029e2151a7c [3] fixed a system-suspend deadlock: suspend held host_sem
  while waiting for START STOP UNIT, SCSI EH blocked that command in
  SHOST_RECOVERY, and UFS recovery waited for host_sem.

- 01d5e237b339 [4] fixed a resume-path failure where SCSI EH restored the
  device after START STOP UNIT timed out, but the command retry still failed
  because the host remained in SHOST_RECOVERY.

The latter two fixes handle PM command timeouts in the UFS timeout path
instead of in the generic SCSI EH path.

The in-SCSI alternative is a complete UFS eh_strategy_handler, as used by
libata and libsas. Such a handler must own every failed command, retry or
finish it, and leave the SCSI EH state consistent. It would still retain
the SCSI EH thread, host-wide request blocking, scsi_cmnd ownership,
the SCSI PM/device hierarchy, and the need to order EH against PM requests.

The proposed per-device SCSI EH work [5], which proposes recovery of one
device without immediately blocking the whole host, is also relevant.
We would like to compare this approach with a UFS host control domain
attached directly to blk-mq.

Since the RFC, we have studied the SCSI-UFS paths in more detail and extended
the prototype [6] with error handling. Our position is that one UFS host
control domain should own request and controller-event recovery, while blk-mq
continues to own request allocation, tags, quiescing, requeueing, and final
completion. RUFS reorganizes recovery processes into Task, Logical Unit, and
Host/controller scopes.

The prototype demonstrates this ownership model for error handling. For power
management it remains a hypothesis: the history above suggests that PM should
share the same control domain, but we have not implemented or proved that yet.
We also do not claim that userspace compatibility is solved or that the
standalone design is already a valid replacement.

James Bottomley warned during the RFC review that the required SCSI
functionality is larger and subtler than it first appears, and the omissions
will surface in the field, especially in error handling. The RFC was
incomplete in exactly this way.

UFS does not need every generic SCSI EH stage. Target and bus reset have
no UFS counterpart, and ufshcd implements only the abort, device-reset,
and host-reset handlers. UFS response UPIUs provide autosense data, so RUFS
does not need the generic REQUEST SENSE fallback for transports without
autosense. The UFS and sd functionality that remains relevant must
nevertheless be complete.

The current status against the gaps raised by Bean Huo and Bart Van Assche is:

Implemented:

- SDB and MCQ timeout recovery through QUERY TASK, ABORT TASK, LOGICAL RESET,
  and controller restoration.

- Typed UTP, UIC, link, and fatal controller-event handling.

- Residual count handling, bounded UNIT ATTENTION/BUSY retry,
  request disposition, and fail-stop behavior.

- Recovery, device-removal, and shutdown serialization.

Not resolved or not implemented:

- Discards of 4 GiB or more currently fail.

- Write cache and FUA are not advertised.

- LU discovery scans 0..bNumberLU instead of using REPORT LUNS.

- Shutdown does not send START STOP UNIT.

- Runtime/system PM, /dev/sg*, /dev/bsg* and zoned UFS are absent.

Normal I/O has been tested on PCI and Qualcomm SDB hardware. The new EH paths
have only been tested on QEMU so far. The tests cover timeouts, ABORT TASK,
LOGICAL RESET, controller restoration, malformed completions,
and recovery/removal races. Some fault tests use local QEMU-UFS changes.
Logical-unit and controller recovery have not yet been tested or validated
on real hardware.

We would like to discuss:

1. What SCSI EH guarantees or responsibilities are still missing from
   the UFS Task/LU/Host-Controller recovery model?

2. What implementation, validation, and migration criteria are required
   before this architecture could be considered as a possible replacement?

3. Which existing UFS management and userspace interfaces must remain
   compatible, and where should that compatibility be implemented?

The prototype is written in Rust, but the session is about UFS architecture
and subsystem boundaries, not the implementation language. We plan to post a
new patch version by the end of March 2027 as a basis for discussion. It will
include the EH work above, but we do not expect PM to be complete by then.

Our goal is to identify incorrect assumptions and missing responsibilities,
and to agree on what must be demonstrated before deciding whether this
architecture is worth developing further.

[1] https://lore.kernel.org/rust-for-linux/20260912-rufs-private-v1-1-716db733e655@samsung.com/
[2] https://lore.kernel.org/linux-scsi/20210917144349.14058-1-adrian.hunter@intel.com/
[3] https://lore.kernel.org/linux-scsi/20221018202958.1902564-11-bvanassche@acm.org/
[4] https://lore.kernel.org/linux-scsi/20260605112034.3802540-1-hongjiefang@asrmicro.com/
[5] https://lore.kernel.org/linux-scsi/20251128143143.1947791-1-jiangjianjun3@huawei.com/
[6] https://github.com/SamsungDS/rufs/tree/rufs-7.3/public

Regards,
Jaemyung Lee
Andreas Hindborg
