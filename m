Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230330;
	b=l6Feh1DCgMle7lLpuZytuSXz/0TSPHQkHZJTtFyxLcwruVO7CmN6j+LmuoVdifI/U6C4
	 gC8DdojmwHEYYsJs6Kfth83Py7Z+DNPtwRs9JAUdd5rzbLVWxvMi32HOlkXS3dhF2mPZb
	 51AKHl/FMYxcZAWMsJoKEb8PnM2oKbePYvBifqEoo6FxuZ44PEA7PVHNjlbhZ7cSi6fwC
	 r1qbwZInPuShrhBl6mUIVfAOwPGQvxeRihvq+1XZt2ruV+It8A4PmUiMlq5cYehKQ6kqP
	 N0ylVGr8mVD+z5OPrD9Ihtw/fVUiIQFRGTRMdza4DQv6KfDOqXlg2vv9wfugaHlT0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230330;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=up7fjKwl0qz/RSMHIePspnN5UipsckQdZ/hvhlvX6Ls=;
	b=XKObLjlWmhhqfxDppme5Dvq00o+4K5SvOa9fJ0GDhx2VrUpsSv/6Pisvihz6TR5CMjze
	 X3bPUF61pZSNcwqLxJmLnXZCtUGmg3b9IAWacCF6GLK8WpmrZiDWi6A3HfWMO5ktwAAcy
	 SX3pbdUrctVNqT+leLOh9x6EW2sP1EL4uoX8StmgGzA77e8dsaeviGWtYekBzfvTGrYKj
	 KhkUxaFPyO+Uz6H8ILr5XpOvV/cqHWd72W/1lXy/MJpet9aYf3nS392YmoE6AT5A4xnXy
	 Isrnkzsau+LZKiGi7S38mP1HVdY+xAgkNljdBRw3zHtEv+C2Myvp1PKl9UrSPLm1jsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HaediPid;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E95606A33B
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 06:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E95606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HaediPid
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DsTDeT8NhtLJpak3ss7JLMztbMI3qTanI5nb9oxFJvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797230324; v=1; x=1797835124;
 b=HaediPidqP2AiDDzotIh3VYkBjYrQHT4yQYxtURY8dCz6Dfv37xDbhqw4AfoBmGPz6DnDzLY
 ardAvr/Jct5wCWQYM+DD9mKUO6xymCMttFsJr2UTKwJp5HDfQ1+xGocCDtrHcbdZIhNTQeFQ99l
 gJvDmyiqwUOUA9Sb4uWDX9ww=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 87af1b486e053e20;
	Mon, 14 Dec 2026 06:38:44 +0000
X-Mizu-Trace-ID: 87af1b486e053e20
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/2] scsi: avoid an RCU barrier on every SCSI host release
Date: Mon, 14 Dec 2026 01:38:35 -0500
Message-Id: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOuOH2sC/x3NQQqDQAxG4atI1gbMtAzYq4iL0fnVgGhJRATx7
 h26fJvv3eQwhdOnuslwquu+lZC6onFJ2wzWXJpCE6IEefOEdLCPrrzsfrBhRXLwkKw4xllibFv
 IkF8NFeRrmPT6D7r+eX5tQ4RkcAAAAA==
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a SCSI host waits for an RCU barrier, even though only hosts
that ran error handling have a callback to wait for. This makes every
host removal slower, for example an iSCSI logout or a virtio-scsi
unplug.

Patch 1 makes scsi_debug wait for its own RCU callbacks on module exit,
which it currently gets only through the host release barrier. Patch 2
calls rcu_barrier() only for hosts that queued an error handling
callback.

Removing one scsi_debug host gets 31% faster and removing sixteen
hosts in one write 33% faster.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      scsi: scsi_debug: wait for error injection RCU callbacks on exit
      scsi: core: skip rcu_barrier() for hosts that never ran error handling

 drivers/scsi/hosts.c      | 3 ++-
 drivers/scsi/scsi_debug.c | 3 +++
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 4 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-scsi-host-release-barrier-d16699e1bd30

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

