Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434200;
	b=I8wgvQWecoZqLmBS2QZl62KHHPyMUICioXirBr3UY8PD0/LK7kcUIIyEmWDpuIxLRIOm
	 OIZYNvDjT6aM9oOe8IhCOHNg8rxMwcSAoOi4eUoRI4MMNYJN9IrhVn5PVtZ46+uXEyvNv
	 uAqSS51YTSlfyCCGo/PI+LvMn1Bo1op5mAaoDBUK2rI8OnAnkRuNrMMnN3kKxMT83I+oR
	 d4LLGPXBk3vFAAyPscL4/TXiqI5zAnT2ySzq0zJBlftlFt/WtujqaIqLHs58ws37wgrNu
	 sfFoH3eAouFvDUDUhAoNJ8ibks/dALkBYyCp1W1FU/oTrcVEPV7A5ZIVB6Gomb3mhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434200;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cop4cuhluQNRMDNZU0psI+Z6XrYDsEcHP0KtmQkZ+6M=;
	b=yvaEo/342swW6YS0qllfrIIBHFl/8JTe6B7fdFZKY4Gav++7TxzP4srHuqulouHgxYMA
	 CSfrC/f2Z3TMXJcRlOW/hnJ+ACiMJnDQ0wSuK2WgxiY+C3YlS9ht3No6qeZxx+CSnP2Sa
	 luuvI+Rdr7VuXhQw/zuj7N+U1QjuswK+dP8Kub3foafTKlguFpQcNJRMy9jl8IpL8t6N/
	 Lk4KVEdTuLG6NKMhqHO8r4jelrVx3WHn8ioW3p0lCzLQJDn3SYSoE9ah7PHgIbIXuXTBc
	 gkRnsU28aw68nlwVSVnoV+cl2KkXJ41IK5uz67eNfw3SpErI5dUd+hTb62ZA+9qDcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eTeFho3q;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C93B606A31F;
	Mon, 28 Dec 2026 05:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C93B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eTeFho3q
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id ABA5E20B7166; Sun, 27 Dec 2026 21:03:10 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com ABA5E20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798434190;
	bh=cop4cuhluQNRMDNZU0psI+Z6XrYDsEcHP0KtmQkZ+6M=;
	h=From:To:Cc:Subject:Date:From;
	b=eTeFho3q6m3iSC2cb6/vU/rDZWK8fzH6peRZcx4ohiJmXvvTRe3D+APv9k0SYmiVM
	 pYcmuI78D8lsj/P+riZASF8WIGvJv5Pvx27b3FHqncN5VU94mp0ANHa4HY/L9j2Vk/
	 1xhcTdKBD8PvUC+/fVoz9cQEbjGkHq7eGsB7HMV8=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Shradha Gupta <shradhagupta@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 0/2] Drivers: hv: vmbus: Bound VMBus packet length
Date: Sun, 27 Dec 2026 21:03:04 -0800
Message-ID: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

This series hardens the VMBus ring write and packet send paths. It is
preventive; no failure has been observed under normal queue settings.

Patch 1 checks the ring write size for overflow. Patch 2 checks the
packet length before encoding it and caps storvsc transfers based on
the VMBus packet length field. At probe only, storvsc rejects host
limits below one guest page. It completes commands locally when VMBus
rejects their packet length before sending.

Changes since v1:
- Rebase onto hyperv-next at 155cc39c019b.
- Patch 1: no code change; add Michael Kelley's Reviewed-by.
- Patch 2: explain the distinction between the block-layer default and
  the hardware maximum. Check the minimum transfer size at probe before
  requesting subchannels, leave hibernation resume unchanged and handle
  packet-length errors in queuecommand.
- Drop the stable backport request.

v1: https://lore.kernel.org/all/20261208061221.755016-1-shradhagupta@linux.microsoft.com/

Testing covered x86-64 and arm64 builds and arithmetic boundary checks,
but not live Hyper-V guest I/O or hibernation.

Shradha Gupta (2):
  Drivers: hv: vmbus: Prevent overflow of ring buffer write size
  Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers

 drivers/hv/channel.c       | 28 +++++++++++++++++---
 drivers/hv/ring_buffer.c   |  8 ++++--
 drivers/scsi/storvsc_drv.c | 52 ++++++++++++++++++++++++++++----------
 include/linux/hyperv.h     |  6 +++++
 4 files changed, 74 insertions(+), 20 deletions(-)


base-commit: 155cc39c019b5f0a2dbc85601064e09a920129c2
-- 
2.43.0

