Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710346;
	b=dIjvkErXAGi9Uw0IljBYuiazIQ5kk9jZb6/CsHXc6YXqp9XMypkJ6HZYc59JzqRZQDM4
	 5p/EZi1dHabK2ngkWaq8NEp7e8YIss9tzmGq4igmRF8LDIEJhadBdDpRFJPjh/dumtl6B
	 bAwxZ5QYWRKiH4tcIMeCPPLMeAo50RNTrmK9gftqJAgBVe5w/HkkvbnTwcB7bgAlmaEvw
	 Z9JIxActXBYkRUu6Z2K9J6yyDxDY/Xzrd+89sQ7FIm1YdiOgRuvVVmjf9EB2bpWp0WBUj
	 WPJ+vgkUK+DgkxAKS3uBUzhst8kXNuygpTBn+e4x/vTkoyIb6xJXOyx9cYeRG6vhvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710346;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SKEVB+oSrqLvupUQgqyX7+skQuGbThj44e7frXz5r5k=;
	b=wHZGoX/Er3+4HmWQkArtm1EgnZ3Pj4SAaHmmn6EcNu5k85m6yYpPq3rGIjtyX7lopbvQ
	 QUUF2Eue1EK9YW5sZxk1v05PXIy+g2QeT4o9O165Y1T4VT90qY81ejXwhL6EStXaNIv0c
	 yAIQ/FNd78SgoNKo/svGb3pMy7ge3gZl9Vmk3k+QGpZ1hpGEIBHCzNvl6PbJg4Ikjuxi9
	 GBClVoukzmu0B6c7Uy/+uoDGN3An1HAhLNxYuKfQ3vB2lZ+x01QJHndQG+wO72ry/xiUM
	 C8jJicgr7oZx/159htBwsBMUzBkQ5Hz9HBH/cD2OHCELEmjqR8ke/I0RXINwRUpZhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hbKpz1G6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B846B606A31D;
	Tue,  8 Dec 2026 06:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B846B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hbKpz1G6
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 29F3D20B717A; Mon,  7 Dec 2026 22:12:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 29F3D20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796710343;
	bh=SKEVB+oSrqLvupUQgqyX7+skQuGbThj44e7frXz5r5k=;
	h=From:To:Cc:Subject:Date:From;
	b=hbKpz1G6xmXWivP5IZ9Te5gMCiC6GsBRQH2ywnGk11ziYqvqYbB28jwVH6aREhYMk
	 mUqZc8//h/pUqNL5KU9wzUnVkTZIGo7TylmtuR5gZ9moY/8/ZaEYvMFIBgNZtjbHKh
	 Ru6VFlMdrweE8JhsPD6xTu6ZRM/yFmDTfbiwNMvA=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: "K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 0/2] Drivers: hv: vmbus: Bound VMBus packet length
Date: Mon,  7 Dec 2026 22:12:18 -0800
Message-ID: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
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

The VMBus packet descriptor stores the packet length in 8-byte units in
a 16-bit field, and hv_ringbuffer_write() sums caller-supplied lengths
in a u32. Neither is checked today. storvsc can build a packet that
overflows the descriptor when the host advertises a max_transfer_bytes
of about 256 MiB or more.

Patch 1 checks the kvec length sum in hv_ringbuffer_write() for
overflow.

Patch 2 rejects over-long packets in the VMBus send paths and caps the
storvsc transfer size so a request always fits in one packet. The two
changes are kept together because the VMBus check alone would leave an
oversized storvsc request uncompleted.

Shradha Gupta (2):
  Drivers: hv: vmbus: Prevent overflow of ring buffer write size
  Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers

 drivers/hv/channel.c       | 28 ++++++++++++++++++++++++----
 drivers/hv/ring_buffer.c   |  8 ++++++--
 drivers/scsi/storvsc_drv.c | 13 +++++++++++++
 include/linux/hyperv.h     |  6 ++++++
 4 files changed, 49 insertions(+), 6 deletions(-)


base-commit: e6664f2b33db9b6811eb4cec109f06cb2b4f458d
-- 
2.43.0

