Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01510606A337
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gpJIHfra
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXM12dlrz2yrN;
	Sun, 06 Dec 2026 02:28:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796484509;
	cv=none; b=oEoWRrF+nv8MslkcZSdnbN3uxxgSpiyheHJlzw31/kwP8AWAVwlISfw75E1BO585WbJgu24w5AyrllJo95P18nzAQGX7w/SaOTv9jwYwuwTvljYdm8q6JO9k8qlyRdXFg74AccdVzGgc+556ZWpXxl33eQB9rkwMnmr8HYOuEsHmY19nKeDtCrO7OaPlMeNHOlxUFsi4MzxS9dlfPKWCdniBYwZDVJnHjbLvxgeFN36B8WJV42PPt3qogWu+5FC+19QaLgI40hy0KdK18TrRwDL5TyzBsgr+V4e/ZDiXKZlE2pfouJY81gBxp5Ld5a2TOeBGU0EpaGNwitIFkxcXNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796484509; c=relaxed/relaxed;
	bh=oWjywF5bUTC6lOWSzUn29zUPbqSr7puWVlepSRuZ/2g=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=OKi7OdMMfut2RjcGMOceMafuj/aDLd4+1du8d5gCK/kNqoT0LGI1gGiaUAgnyCOR2huAu8yrfauPOWtiqI5dI2gp1kheU0MCKHdzZN/bGDjTzAcUR8XFdUQt6BSjFa7FO1HSwHtX5dneaSPn0TupxixWjWrYkst+Y0Oojbd3+HaV32isiWa9NL7DGHuq5b4+F2giR5SYp+2FPmCqa9AIG89+G6fqjRpALQ8y7gTX3E5QPATVUfCoqd1vFCMtr0v5m8ZdTDH5lZWF0FehJOblUx0nBQ5eUNrDFok1wOf//IFvIPtsHxLy73Dwl5gr5RUnOp699jgzkebrA+Mgv6NXyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gpJIHfra; dkim-atps=neutral; spf=pass (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gpJIHfra;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (unknown [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhXLz753yz2yS0
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 02:28:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oW
	jywF5bUTC6lOWSzUn29zUPbqSr7puWVlepSRuZ/2g=; b=gpJIHfraoxKervzYCA
	Vq6WTo6UnogxnmMU4TNTUdcfbk8AymOs2mBVh7ZeQCGoV+yhGJA8iC5viK+VpXkV
	Mcpcq2MaaWvW7VeoSbYedIv6sa1IYj3u0MoztiT6Ln5ovXs547AF/Cwdy1nQ1Vjg
	lhwfSw8bK6gnqYzOY3g2WD834=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S2;
	Sat, 05 Dec 2026 23:27:17 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v3 0/2] cpufreq: powernv: Fix cleanup of driver data
Date: Sat,  5 Dec 2026 23:26:51 +0800
Message-Id: <20261205152653.2722808-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF1DWw4kGF4rurW7urWxWFg_yoW3KFX_ua
	yYgr92gw48Jas2yFZ8KF4SvrZ3WF4xGF1v9F1qgry5Jr97Jan0yrZrXw18t3W3ua1YkFs3
	ur4DAw48Aw1xZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRM8nYUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RVArmsULVUm6QAA3e
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes resource cleanup on initialization failure and
module unload in the PowerNV CPU frequency driver.

Patch 1 waits for the frequency limit check on the other CPU to
finish before the driver frees the chip data.
Patch 2 frees the frequency lookup table on initialization failure
and module unload.

Changes in v3:
- Add details to commit message. Thanks, Zhongqiu!

Changes in v2:
- Add patch 1 before the original cleanup, as suggested by Zhongqiu.
  Thanks, Zhongqiu!

Compile testing passed.

Haoxiang Li (2):
  cpufreq: powernv: Fix use-after-free in throttle check
  cpufreq: powernv: Free the P-state reverse map on init failure and
    exit

 drivers/cpufreq/powernv-cpufreq.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1


