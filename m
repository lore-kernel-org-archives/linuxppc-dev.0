Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1044E606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 15:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XhEL22KG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgJkr0bfgz2xLs;
	Fri, 04 Dec 2026 02:41:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796312484;
	cv=none; b=Cq1I1bNbD/KXXy+FVlN+eGpx6jYNQx8KuQLZabQihAUG4vvYIU1Qr61VgTs8BoPT89PGOtvkSNzc5Bp1MyX86SXA34wL5EdNNuWauKNddCZoOYowqQSTFSIgbeWUxo8J45ZCwCSaQ6qRK3vIOFKCUhE8O6akB1tGaZJ+Qr6h4zvXgiSN/2kZIj1UDp/chGveUKzDYAMy8THEgur+6RioD55yDNli/AiuYphzMTxL3YbrjeOD11bYPPFXBlWZnaGFJzpLNEdyE+o+PydBDT8I8uLPfWAiupUXzK6MYroE20/xvAv6hlUQHXWug9QDIKpBsLPSsbMmsgTewld6i6+mnA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796312484; c=relaxed/relaxed;
	bh=ttmslPu85OVetGJkaAbo34/ciNc3a5RqtVENntzXqBg=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=iOY4ZSEYYfx+38LEAAKh+983fdl/W9Z9K1XhCVs3P7A+qTH9FjP9xj0LR//MNR8H952Aa9gJzfGLKxp706AgOtkQDLfzocjYtAn7iSJ1Cf/v5XN5LpjPtdovZd/yQBJdAVyZ8bXdormYHR4fZ0itmwF/oviZwrx09Hko33P8i1GsRmARps5NiUj3JhiUGdLjbUcM04HC3FBWmUVQQCLMPo4379Vn+NAFw6cBzzzSoX1n0Tecztg4zY0iKyuS1icr+a39JQWgkvxfCMnR+3F+2MAhp/jRW+17JXt4Av0+o1ZD0fJq7O1uCHvqcf607dSRK4Vy50hYu4fDP+kaH85n2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XhEL22KG; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XhEL22KG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgJkm0RZnz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:41:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tt
	mslPu85OVetGJkaAbo34/ciNc3a5RqtVENntzXqBg=; b=XhEL22KGb/zes+Czw2
	13mYOrs9Dqv6sLj11084M73CGlWrRS1HueAw7C+hq3NmL62v2ykHgHCAA+EWDWUh
	MebK9lByOOz3iyIQXvz8SDGoxlWQXacaOuAxmDSGK8zeEn9l6nZqOBSIc2ZositZ
	WpMiIQQzvuiAM1ryMhvob1dCs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxxJjRFr8hCIMA--.39451S2;
	Thu, 03 Dec 2026 23:39:54 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: zhongqiu.han@oss.qualcomm.com,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2 0/2] cpufreq: powernv: Fix cleanup of driver data
Date: Thu,  3 Dec 2026 23:39:41 +0800
Message-Id: <20261203153943.1001030-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3XxxJjRFr8hCIMA--.39451S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF1DWw4kGF4rurWxGw4Durg_yoW3Arc_u3
	yYgr92gw48Ja92kFZ8Kr4SvrZ3WF4xGF1v9FyqgF98GrykJanYyrZ7uw1rt3W2gF4jkFs3
	ur4qyw48A34xZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtbyZUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QuUA2sRjUtNMwAA3z
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Changes in v2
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


