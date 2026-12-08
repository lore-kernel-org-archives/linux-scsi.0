Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697216;
	b=rtfyfj+ZZhV/mds7zcWl1Wh4WWUSFOq29XNPp5Uwe9PEprWYP+nrXORMBABYgzi9ca+d
	 b25+u+ijZgYGjYTycXdQTj0ggbMVPbwguZSr9rONvh4CTmDbYfteZAAVPXTXdXmyYQEfZ
	 6b49N3e0nalJ3ihew2CFOuX+aoDAXGiPIVxPMzQy5LnFs3xbFkZ8lioIAyPze6mApog8a
	 U+3gTPA0alqXhhhcWWDM5vmzbjCWcLjenXGLiIkW6MUp7Jc90xUu6bD3wEwn7X01AyXmT
	 i12B7QcuL8Mnern8NvUlGf8u30ZhQXj1BsZ0lJm7arfgVBokncdRNbsbhDUxhJnv7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Eriy3fBQhNIFu5ssdtwAeTSd3NwEb0zUEeiBa7cF7y0=;
	b=Aa1eERUgc9WjQcRWUM3bKlBUi2ZVzRMJMofxI1rWwHX2SXjXUIuKfOJ7yv55hmibX5zH
	 Tq53OhWG7nhAQYZGMA9va9vkXxuslKJoXG5/ZSHrE9QKIvzSf7AmJZwEQF8xa8BSn64aI
	 4f2Xe4kLQ27cxlKFneSJP+dOc/s6A2zFDlGoS8yKVEVRarUGDP33kiYGQwDTbz/WsXqmD
	 ZiobY/s5n8ofmguYkZfuHptlAst0SA0Glpy+GW/Nx3aSTmqD5yk0u+wdRgFRMyLNl0MnG
	 1LuxmAiB8FLyrN9D+cpBkz6XRhGxjKSNR8GsqKGC583kaslOMw575a+CoTFRZfqaS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ps45jdt+;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CBC606A680
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 02:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CBC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ps45jdt+
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df43ca2a45so2801595b3a.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 18:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796697213; x=1797302013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eriy3fBQhNIFu5ssdtwAeTSd3NwEb0zUEeiBa7cF7y0=;
        b=Ps45jdt+5V6KsMPEaTVu9YjxNdrqo64pvBwDsoUhsTn9tVIkQM461cGEEOHTIepBFT
         WHDNn0z4/ONsfWyt0iZgnl4v9g7m1hhjc0rmkkv0IpPSHMGeNT4Je0bXNMAbvOWXaeZz
         P9nZFMkulsS3Zhg5wDeehAk0ATvWvfISUmSgLQNWAv3q/h31hYwXQiOA14JQSkdLEBMr
         z7zZUWMPEWwfR7ZU9x1NXgjrcZ21zIC1C1w8r+uHoEfoNlIczYMiRx3nkO8TgetMeTGs
         kWGg8hByCSIWvbC7wBjqjOJoe0w4W7E154XnH+jpsIRTcE7BZRLQz7cRNyLHyJkctxFr
         a5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697213; x=1797302013;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eriy3fBQhNIFu5ssdtwAeTSd3NwEb0zUEeiBa7cF7y0=;
        b=c2SwxaBoxe+ppF6IeTY9eiKw+vX7POnY37hTDN/ugknlU9SBb6hjoDZLgDtSPQZwWl
         u8iJcdxWr2Dn4s4oTI3LsyzASNxpExGrFz6GGkGfai1uXGG2X+wy4VYGg9jyyUPirWBv
         gLZ1i6Fr4LX5KjY/OeIYaYmNr3EeNcaOqACzfOlZBX24fRwIe5YvBjCuo1lw0asJJ2Gt
         2K0srwtebtUp023F2MbKbth1mSEf0va+WPpJ2M3gLeEY/AboIwX+Eq323doqKDpKUU2M
         j58+9IjdgSBGeitHVQb6MUG3Auu2bw6xS7GfYvPBLvFO2mgLYgZI5HilcoR9op0/zKY/
         n5sg==
X-Gm-Message-State: APuU4Z+UxkP1mNMhHVL0DsqbJDvitZyDKlpu30NGtIEYw1ro8hpOGUu0
	WW/MdHauaQ4Koh7SR4uIubOmDVk324gFMg5r/P+c0HjdJ5iADTf0xPJfb/an3HxM0pRw0OOUrdZ
	OvbX0aM96qyszMl4umknNeKlby4rt1v0yAvJ9o8NehSxnSSBv9JRkzBhhLNT6j94rpjN+XM47L2
	sXPG5/3429W+xBLn7ETgfIVoDhH7zBxD4VVF2Uje9XaxUKeWDnodak
X-Received: from pfbhc21.prod.google.com ([2002:a05:6a00:6515:b0:88c:e369:e5a4])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:6c85:b0:8e0:cde3:fa5b with SMTP id d2e1a72fcca58-8e0cde3fdeemr6004734b3a.21.1796697213239;
 Mon, 07 Dec 2026 18:33:33 -0800 (PST)
Date: Tue,  8 Dec 2026 10:33:28 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208023330.1546554-1-powenkao@google.com>
Subject: [PATCH v2 0/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Single-shot RX FOM measurements during UFS TX EQTR can exhibit
run-to-run jitter, causing suboptimal preset selection when nearby
presets have similar eye margins. This series adds configurable
multi-run FOM averaging and full-precision FOM sum ranking to TX EQTR.

Patch 1 factors the per-preset measurement steps out of
__ufshcd_tx_eqtr() into ufshcd_measure_tx_eqtr_fom() with no
functional change.

Patch 2 adds the txeq_meas_loops module parameter (default: 1, range:
1-100), repeats per-preset measurements with FOM sum ranking and
any-run pre-coding, counts failed RX_FOM reads as 0 against the fixed
meas_loops divisor while storing the averaged RX_FOM byte for debugfs,
and leaves preset selection unchanged at the default setting.

Changes in v2:
- Patch 1: Keep "Steps 3-5" comment at the __ufshcd_tx_eqtr() call site
  and drop "Step N" prefixes inside ufshcd_measure_tx_eqtr_fom() (Bean).
- Patch 2: Enable pre-coding if RX_FOM[7] is set in any run instead of
  majority vote, and drop redundant RX_FOM_VALUE_MASK on avg_fom (Bean).

Link: https://lore.kernel.org/linux-scsi/20261204114249.2115343-1-powenkao@google.com/

Brian Kao (2):
  scsi: ufs: core: Factor out TX EQTR preset measurement helper
  scsi: ufs: core: Support multi-run FOM averaging during TX EQTR

 drivers/ufs/core/ufs-txeq.c | 202 +++++++++++++++++++++++++++++-------
 1 file changed, 167 insertions(+), 35 deletions(-)


base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
-- 
2.56.1.987.g2ec0ab4260-goog

