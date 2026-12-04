Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82085606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 04:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VhmoKpGh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgf941sYBz2xns;
	Fri, 04 Dec 2026 15:46:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796359608;
	cv=none; b=NEha2Nb/Z0KUfYatrm0ya93DKoIsdKYO55Sjku9360jpCXsuGBrmW3WwV4npG2qgreSNPCarf4AOdbAb+Mb1HWRFO6J+zG9HzJcmVFa/IPTFgnX36y533V58XdCsUUyrYJ7Ivly/SPmyZxI+5Y18dK06bJlhOV6BzZ+1Zhl5fxB+kNPruBnqbhqKy2zZPfAM1JSUGro0MrtdQPC1Jepm6Tqv5Gs+h16fCluL/G+XPu/NK1Pu9dA9nf3Ai23yoLq/FJM6XBO6DPJPcm/7Ng4vcDFhpfxhFdxNr7kJ6OEZwx1ojXkB+4rOtv934CCTa0iQpiH9kMM3GgvDWXecmVHZpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796359608; c=relaxed/relaxed;
	bh=QpMx/x+/ljirLApbYVGsPBelSmWwcBqKnYFk93g154E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 MIME-Version:Message-ID; b=bhaN+MSBAGFMSlQb81964aW1lGSgtuREpiVvVGOcpOkkctTTl6NW0xsyEL8hCfM+U+kIpvUdx+BXq/jQo/IYWGJVk9H/0oAxMh7UMpTMXiReNNCV9Qsre4xkJaqTdBNitf6M9wJVlXxhikAW3cy7hFAHXCGONK/o/B3wZTYHEeIeyE3DWzAVQGOxpMVka59AhA48vNXidIXS5Tfb0/OhkxQ5Cj62vrbcbUX02juGxj7kGg1sLFXl632xuonaffZdYtk6digTvBCJjd7sQ5DILWJ+RKJ1s44IspBo9pJ9q/qWAnsy9fauk+mBdspoWQNGNtAuPJ2fxgQcL1b/Wxr6sw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VhmoKpGh; dkim-atps=neutral; spf=pass (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VhmoKpGh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgf9006hWz2xjM
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:46:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=QpMx/x+/ljirLApbYVGsPBelSmWwcBqKnYFk93g154E=; b=V
	hmoKpGhJgPWN2OLlG09RAeWNHhiK+2onJfXijtrWy9gsuZiQ3EVrCC3VZjlwkHFg
	mlS4V3UmCi5LqGpb2xLFhpIAxGB4U8ViNWX0Ffa6gnlVEQYF5SUO5H1PRVVD5F/d
	FKJEKt/VZdeRBC2f8XYQtUMj04xdB520/s9QJUCumA=
Date: Fri, 4 Dec 2026 12:45:46 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Zhongqiu Han" <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com, linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-2-haoxiang_li2024@163.com>
 <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
X-NTES-SC: AL_Qu2SBP+etk0v4CKcZekfmUwSj+s8WsO0vf4i245fO5B+jCfp8zsiV2NFGEr73dqwESSpojG4dChuzMtLTYJlcJI0aOtqaSnnG8LNqYQ2hgsLig==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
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
Message-ID: <33d0ed0f.3f0f.1a23f5f6588.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bigvCgD3n1x6RRJre917AA--.5827W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RrOPWsSRXp5rQAA3W
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkF0IDIwMjYtMTItMDQgMTI6MTU6MjcsICJaaG9uZ3FpdSBIYW4iIDx6aG9uZ3FpdS5oYW5Ab3Nz
LnF1YWxjb21tLmNvbT4gd3JvdGU6Cgo+Cj5Zb3VyIFNpZ25lZC1vZmYtYnkgaXMgbWlzc2luZywg
cGxlYXNlIGFkZCBpdC4KPgo+QWxzbywgc2luY2UgdGhpcyBtYWtlcyB0aGUgSVBJIHN5bmNocm9u
b3VzLCBwbGVhc2UgZXhwbGFpbiBpbiB0aGUKPmNoYW5nZWxvZyB3aHkgd2FpdGluZyBpcyBzYWZl
IGhlcmUgYW5kIHdoYXQgdGhlIGltcGFjdCBpcywgaS5lLiB0aGUKPmV4dHJhIHRpbWUgdGhlIHdv
cmsgbm93IHNwZW5kcyB3YWl0aW5nIGZvciB0aGUgcmVtb3RlIENQVS4gVGhlIHdvcmsgaXMKPm9u
bHkgcXVldWVkIG9uIE9DQyB0aHJvdHRsZSBldmVudHMsIGUuZy4gdGhlcm1hbCBvciBwb3dlciBj
YXAgdGhyb3R0bGUKPm1lc3NhZ2VzIGFuZCBPQ0MgcmVzZXQgcmVjb3ZlcnkuCj4KCk9oIHRoYW5r
cyBhIGxvdCEgSSB3aWxsIGFkZCBkZXRhaWxzIGluIG5leHQgdmVyc2lvbi4KCkJlc3QgUmVnYXJk
cywKSGFveGlhbmcgTGk=

