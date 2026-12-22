Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912442;
	b=xmbb+RZzzWCtc2sWFlVS+tOiSdowxza0TCaWRe9BxL7s+6gKclZVT+owxIIuUnUFxGD0
	 dFAPDHggooswmY1AiN/NjIwaH0Wek3w3vkuzphK0utVdZqXypadqOW7nLcHlqX6/y0n34
	 0KytK6fl+OegbhJby5sNUM47f9opN3RKnezqzn46JOWmChc0+pJ6mPYwFHcLyChdauvDE
	 cJQOLKQbHyY9fxQOGOStG3DYEfmtMIqM+d/Xo4KoyU3s2LdG+RYhP8H8KT26v/bo+RMkr
	 P63VWl4jWAGAACl0UKYNZrOZhbhezRhtzKvwkQub6GepxmMr0u1kIDeWEy8FKirSWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
	b=O8RkfKqguiD5LY9c6Df9SQuN89sqKi2NEXBlCJAmwd/xsuY4DrWu9E75MX2Dn0Sa68m7
	 EOuzmwz9ManDgkpQWv3/Pd/M75KeFJIcuhp/Up8/TWQynwPVUh9I1wXLWgw+I365Zg5tM
	 umaN4HgtaN5dK4GtlNw82Ij7AFt5wWcNMQ9P4e+dRFlIiqQnMcsB/rQsXSGUtbIOKRcIo
	 dX4JWUmac4tuWpmYaLX6dmkKcYmC78REqLerNWN7q2m9VdK6H6i27PAuukyAv+yt/wsl3
	 u0BBJ3j/TAeTvm5svswhbWUuuY+JTueDPrsWSuvY0/YqHIwA+m30YEf3qodWvu2k3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPXBppnx;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ACC606A6A5
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ACC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPXBppnx
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-515e9ea9af1so239102fac.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 20:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912439; x=1798517239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
        b=zPXBppnx2vLbLEsOpTSEkKt5nrnPAPgC0HvQgXTKF5oOpfs780/cyi40coolPeStwg
         yPDbkQ9ruY6bNldn5ZSf1Kn8qhRyIj2lilGbDq1hUb7++tMiV1MkgwWjHjKcO6SxyO1m
         AT7T9be+6FYG0nb+Goo5Xg1VFkniy6FS+kryZp1XBjdqfmINvEwq1U3uQvh8gJhP60Bj
         svwbf/qragkXpZA6ugtjNnfU+otaR++YC3uIXgh4ZkWXBXfD98Ay7EvWMq6NXdJN4D7R
         AUzQKqf5S4kBrFQrUwWlYtqUJNT7DPckHgtnSOSArVCFrDLY4dAjcj1s+gn72O/pgpYC
         0SfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912439; x=1798517239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
        b=eqJaQYM/ZJjA3lJsW7LAhZTS7OuaJYpR1Kv6Q5TUyiWTHsaI/bqDHUWes7Qs7vK1/C
         liihGlwjqXpEoZzp4y6vMkGkDxG5ruucYmyMPJlzAlMNxyqtriLCboJANNbiXeGcssrd
         iG8qFp+nbW0BLIptqa8WE0wwJmJUy7Mjkv4akLdSEMY+6aCwb2O0KVljqLPSmttTq4Pf
         jkjD/cb88xjRrXrkU9G8T+LkJnx2jCNsxZVRUDyxctQOZnmRNt9bjKxcBGEkI20Y7Hfe
         z3qXlyqTD4wWt2YhuzrE/NauIyLG/eAxrVJM32vIge1wZyD5cF87KlSzPAicVN4zshlp
         iN/w==
X-Forwarded-Encrypted: i=1; AL+hErEFsU6xzlndM+Xpm4z7R3O7rz03TK1fV1KabLL5MuLSnOm+kGw95GFHRGQNSvf4rKr76aE7l0te6cYA@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRMRVmTe4V/9ecUvsvgJV0IVgqQlA8vikEV17B9fAR2hODASl
	YVU5AeDtZeGamwdAwOeT2tQdlVHDSF8PnqhsctNDK4vedYUr0s9wGE5wCyMiMA==
X-Gm-Gg: AZFdTZeyd6PAaZpt4G/dZUSsx3Jr1m3VLPAz0U2Vr1wVoQS8TTxPRIYEq7Wm4FEVv1B
	7XWtb2oggyPGk51HJKdA6O/Yo7VYPjGg+ANJU89zf7QSZcyF6Owl6fes2Va4nCi6tojUptQ/THa
	IF1TcF25s7Qn5sobNlPxB2FHFVUo0svm/UC3zjTB/3Wf9XddzPOf6K1qchIZfjS9KCFCslDso59
	jWKvNY3DaLaxkE5fM2gqmG6kBaTxv2NfnEnk2AlxU1TrCWzkloRXNxc61lQLV8eRrTdw4yrcBsv
	G8Q1+5OOzXlYqp3qTixV24XoJMLNTJnBINPCjOCGjCfv8U90Y8Y8TFXB3kakUOM+DrZyJz3HE9P
	AFrhHkcbiwl5/9Goh7mSGcl2EWprR3eytZLtvqsubkLW86B/L45EuyBNxxmi7G6gQ/mqmkiBiug
	BCsdZt8bVmBbOu8MhNixeZhI8xOgLrTP4SfanwrMXUSfXh0mmfkv/2uOggo7ObnNnC8F5W8TMYu
	J+SilLk4yvEx5Ks0iIu02wH1eEoLOfpyW1LQwGp8tnLLCrxUYTQzW/G1vEZpozijKHymt1Eavnl
	J8/rUiHVccPMNJboq1KnG8UJ1MuUwOXrKcuJKczgvBMFPJphK8sxFKvOERi8L4r6WWPRCgaufwW
	HfU1kFU0G382QXn4twmfydLoAtrF5da0HI8c9WqZnAcHatJDlgfModOWvbCWgBHfV1nKuxaJ0ND
	u479G7uWzhLtJF
X-Received: by 2002:a05:6808:2387:b0:571:b166:3d77 with SMTP id 5614622812f47-5899cabb9b2mr854221b6e.27.1797912439309;
        Mon, 21 Dec 2026 20:07:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2795919b6e.16.2026.12.21.20.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:07:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	linux-scsi@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] scsi: storvsc: Destroy the error workqueue after closing the channel
Date: Tue, 22 Dec 2026 04:07:11 +0000
Message-ID: <20261222040714.1229230-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

storvsc_remove() destroys handle_error_wq before storvsc_dev_remove()
closes the VMBus channel, and the channel callback queues work on it
until then: a host ENUMERATE_BUS or REMOVE_DEVICE packet, or a failed
I/O completed during scsi_remove_host(), makes it call queue_work() on
the freed workqueue.

Destroy the workqueue after the channel is closed.

Fixes: 436ad9413353 ("scsi: storvsc: Allow only one remove lun work item to be issued per lun")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test. The race needs host packets during remove,
and QEMU has no VMBus storage device.

Late work cannot send I/O on the closing channel: scsi_remove_host()
has left the host in SHOST_DEL, so scans are refused, scsi_host_get()
fails and no devices are left to look up.

Compile-tested only: make W=1 drivers/scsi/storvsc_drv.o on mkp
7.5/scsi-queue 60a37fefc2cf (x86_64), no new warnings.

 drivers/scsi/storvsc_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
index 625db97d1a03..52a10ff42ad0 100644
--- a/drivers/scsi/storvsc_drv.c
+++ b/drivers/scsi/storvsc_drv.c
@@ -2157,9 +2157,9 @@ static void storvsc_remove(struct hv_device *dev)
 		fc_remove_host(host);
 	}
 #endif
-	destroy_workqueue(host_dev->handle_error_wq);
 	scsi_remove_host(host);
 	storvsc_dev_remove(dev);
+	destroy_workqueue(host_dev->handle_error_wq);
 	scsi_host_put(host);
 }
 

base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
-- 
2.56.1

