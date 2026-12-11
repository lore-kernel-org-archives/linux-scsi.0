Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967482;
	b=bXOcLE5KzrnzAZv48WJo2MGLHh/DMgCKBAV24JLTVnpqZ9UDCusdcuhqjicub0KlegNw
	 9CLk3NHy0MpE0cxQiF+qQOwjZu7bhcrIO8vNJVD+zV6NuHigebBsaGH4QVvccoUiqT0Zv
	 V1j5gS9zMpM6CBjnG0XCOz1SCIBzMIafmNmbTVMh5aQQ54B2LJwGHNd+WQWj+VUksdbIo
	 tADXeG2LZixXdWQhVnAjfpsoiVlVhu7AKGyPXHjGr32RbpinuyoCEWp5otq2evAFyT82D
	 KzQ/m14Rd7rEdnAECvAtvzN0qnqNSaN60OCh8sm7kDOQktnk5KAPqpLDRL3rg8qUm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
	b=3lauMLGlXJKqbPuDWf+WC9vS2AapwPH3OR8QTOcOUwf6RnS0RlVMYwiWYmxHMyAe8GDd
	 x8fYA3qxqPRQQnnbUj0JdbjjVTXzHtT74mnVaWghGAipr+rjw2L4PWKS6kIKGql/RUhOc
	 urjzMhDgT2EynWGpuSP5DmdXgCfDsASyiyE86BtrpQ4mxRK8HyIIeOaUPPG7AddCc1d6p
	 chOAmni4wdszB+GP2+w98XG7wGEcpUA9CP31dnm75jiSF/KeeER3Wojyk/KWp61obeWIw
	 +t0+FM04Rf9E/LT1T015BjTa87g6prIqhypdyi1Djs5+S6tATVv9ckXVX8O+93GtfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZK89e+ZL;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEA7606A681
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 05:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEA7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZK89e+ZL
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-864316c3591so462757a34.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 21:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967481; x=1797572281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=ZK89e+ZLZhPvAsstVqa2zdIhXoGeaj+bwhwv5ZmSjNJhsnk2rqbb5GyI3zCZWP2rZ0
         n8GDeXoQvprP07jdKzK/T6P5qgA2sdHLvOzW+KLod3SfuF55bZ+mMCIDflWYx3o2RrQY
         r6SPXLZO+5LUXBr5JF9PUjR0MlHjXT1NHUSnxswtLoQATTCGJSv8TLEoXALKKLDQ9PZK
         m03r+XlhpXfvMTkPCFlJIUN/PV2nME6ohW5fGkT0sJPyrx+f3y1MAnzZiwlpR69aoQt0
         FI9kZscN7jlEdldGvJKLI8jLOaij0+azZ7t2Qyy+hpV6KnEBPpbpqtPC00Vp/4O6d5u3
         A2Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967481; x=1797572281;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=MxtM+qdSlSCDSY0t33Oq2qJ0+QV5ESM2R507W7T2YIFHyn2zMyzOyUdgcMPHXtG+A7
         92c/t/Cm1EF+Jam7jXx9UH/XshYCU3FeFwjHzisFb6eOBrELVIB5Ggq8+c3YFPkIrSdj
         KaL7o+l1jLbKkS8e9zA0+slQI2ivBJ2Upoofe830CMiyqwu5c9jKNwBmB1Oyti9r+e/P
         E5dlHqeVxCmB2a//EnE5hqZh5GJjGi3dhwIR+oZMNw813rDSAtjPfA+1uITWGLIG+JVX
         oAYWB12mrU+yXAWb9+RWrZjSrnSklDRbOIOXFEcSwx1ZqSxpxQ+P5M/YtP2tjtside4m
         qipg==
X-Gm-Message-State: APuU4Z+mbr7TpEz5Sz9qO/KO3deFbyrgMQctvagBg6dbdOm8SWfzr9NJ
	By4Hb8/VU6GA8QVR+7JMNKhPJD8YVAd64FrhLFfvMykh1t66imMk7KfvISewtnX+qP0uwLs2VUD
	TGyDzQs8TZg==
X-Received: from otmm8-n2.prod.google.com ([2002:a05:6830:60c8:20b0:863:ee9a:4882])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:4424:b0:834:b015:ae9e
 with SMTP id 46e09a7af769-8645bf4b81cmr1813227a34.12.1796967474237; Thu, 10
 Dec 2026 21:37:54 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:29 -0800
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
Message-ID: <20261211053731.819146-1-irogers@google.com>
Subject: [PATCH v2 0/2] scsi: qla2xxx: Fix format-string and stack overflow
 bugs in qla2xxx_print_sfp_info()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

v1 fixed the -Wformat-security bug where qla2xxx_print_sfp_info() passed
SFF-8472 transceiver EEPROM strings directly as snprintf() format strings.
Sashiko AI review on v1 [1] flagged a pre-existing stack buffer overflow
immediately below in the same function's PRINT_FIELD() media block
(leading to changes-requested in linux-scsi patchwork).

v2 expands this into a 2-patch series addressing both issues in
qla2xxx_print_sfp_info():

1. Format a0->vendor_name and a0->vendor_pn directly with "%.*s" in
   ql_dbg() (unchanged code from v1).
2. Fix the PRINT_FIELD() stack buffer overflow and truncation by
   enlarging str to char str[128] and switching PRINT_FIELD() from
   strcat() + snprintf() + manual leftover/ptr tracking to bounded
   scnprintf().

Both patches were verified before and after in QEMU (CONFIG_KASAN=y,
CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y,
CONFIG_STACKPROTECTOR_STRONG=y) using a local KUnit harness invoking
qla2xxx_print_sfp_info() on synthetic SFF-8472 EEPROM buffers (reproducing
both the "%08x%08x" format-string expansion and the FORTIFY_SOURCE
__fortify_panic() in strcat() before the fixes, and confirming clean
output with zero sanitizer/WARN splats after). Neither patch was tested on
QLogic Fibre Channel hardware.

Changes since v1:
  - Add patch 2/2 fixing the PRINT_FIELD() stack buffer overflow in the
    SFP Media block (84 bytes > 64) and truncation in the SFP FC Link Tech
    block (77 bytes > 64) flagged by Sashiko AI review [1].
  - Add before/after QEMU KUnit harness verification details for both
    patches.

v1: https://lore.kernel.org/r/20261119170511.1515433-1-irogers@google.com
[1] https://lore.kernel.org/r/sashiko-outbox-223648@kernel.org

Ian Rogers (2):
  scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
  scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()

 drivers/scsi/qla2xxx/qla_init.c | 53 ++++++++++++---------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

