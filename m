Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51283606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 05:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OV8cN61+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfQnr0Dllz2xQK;
	Wed, 02 Dec 2026 16:10:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796188255;
	cv=none; b=hOgS+V516kUONkPIlmuw9/BrS0hP4s533VXZC9EaKBgpyg9nxFeHDOwRhEeaal7RmWyy5Um6GW4B8sHrW52Qf+6vs/0CrOPwK5cgfEF1cCY9cPXsdaL6xnE05Dt7Dha9zTg8eJ85bc9kZVBPfADx8gZFvpOtsNL8SQMObcQo1qpDTWRdQzotGVMnF68cVyp9YnhRqcvAbciqrq44oMPJIO0gWH8bGuiQFxYote/5dB7CMiWbIkLYGGnF/bZUnJCv3h6Xzn//mhP7m6DqjYyCjDhYbc37PgYUwrwzDJkVXmRIIs1CU21Nxl4XATueg60hnnGCHXBsHwoAOmJhdWQFEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796188255; c=relaxed/relaxed;
	bh=4HUIUkDBKAaPxPLhE9r6hhkC1GTOhI28uw/NRM3GDOA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 MIME-Version:Message-ID; b=D2iArnpOGGzMw9DN+pM57ISOg1kBsLKv/H9sE/GOjS9bpHxJurPZuo+qRDIVQu1aJ6Zfsgt4LwIB0w8z73dw8ScE2CKzPbmeltH5pXFwVc0wncE/U4Otc2hTjTDcQyvKZgcJqS7lhGmOberOVRrgmgI2ywB97oS8O8U1eEwpMUdG1+KLNUTe2PNDP60/hdmoe8qCoex3RUfBu9VN/0NP+4vE3hHYB8I1YKwhhQjUBEIxwvlff2fMsmwwVcxiuLbBEiDIzCj5NQyfthFwzbJPY4LqLie+gYyBqIqEl5ECULQ5vqJPFYMfZoJ2Kr6n8LlHTSfNqeQVxY+eFmaEfBdN5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OV8cN61+; dkim-atps=neutral; spf=pass (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OV8cN61+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfQnl2fLtz2xMt
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 16:10:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=4HUIUkDBKAaPxPLhE9r6hhkC1GTOhI28uw/NRM3GDOA=; b=O
	V8cN61+DxBvWANRu/OxrzbhMAIwZnru+NWI/pu3jKT5EDv9fqauyn+E80PozJcP3
	walsBw/8X6wN3qgtvoNvSG2TRyOb/X+KqKa8I/oVjwZnvc5+TEqUIL46W/7ihJ4p
	vL3Q5NJsuRBgle+5rQ0yfoygMOMLIY2Rw9Xt8Hz7Dk=
Received: from haoxiang_li2024$163.com (
 [240e:604:311:b4ab:3145:a0d6:3a92:4c91] ) by ajax-webmail-wmsvr-40-148
 (Coremail) ; Wed, 2 Dec 2026 13:09:36 +0800 (CST)
Date: Wed, 2 Dec 2026 13:09:36 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Zhongqiu Han" <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
	linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] cpufreq: powernv: Free the P-state reverse map on init
 failure and exit
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
References: <20261201160733.3570549-1-haoxiang_li2024@163.com>
 <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
X-NTES-SC: AL_Qu2SBP2Tt0ks4CGfZekfmUwSj+s8WsO0vf4i245fO5B+jCHr9Q4kZXxjF1Tp/OWvGgWrlx2bbRVF7eFdXZR0ZrIB/yobEOWn4w83mZE10orbxA==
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
Message-ID: <119685cc.41ed.1a235287f32.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:lCgvCgDnv90RqA9r1Rp6AA--.4694W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hHMO2sPqBFWEQAA3S
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkF0IDIwMjYtMTItMDIgMTI6Mjk6NDEsICJaaG9uZ3FpdSBIYW4iIDx6aG9uZ3FpdS5oYW5Ab3Nz
LnF1YWxjb21tLmNvbT4gd3JvdGU6Cgo+VGhpcyBpcyBhIHByZS1leGlzdGluZyBVQUY6IHdvcmtf
Zm4ocG93ZXJudl9jcHVmcmVxX3dvcmtfZm4oKSkgc2VuZHMKPnRocm90dGxlX2NoZWNrKCkgdmlh
IGFuIGFzeW5jIElQSSAod2FpdD0wKSwgd2hpY2ggY2FuIHJ1biBhZnRlcgo+Y2xlYW5fY2hpcF9p
bmZvKCkgZnJlZXMgY2hpcHNbXS4gZDBhNzJlZmFjODlkIGFkZGVkIGNhbmNlbF93b3JrX3N5bmMo
KSwKPmJ1dCB0aGF0IGRvZXMgbm90IHdhaXQgZm9yIHRoZSBJUEksIHNvIHRoZSBmaXggaXMgaW5j
b21wbGV0ZS4KPgo+SXQgc2VlbXMgdGhhdCB0aGlzIHBhdGNoIHNsaWdodGx5IHdpZGVucyBpdDog
YSBsYXRlIElQSSB0aGF0IHJhY2VzIHdpdGgKPmZyZWVfcHN0YXRlX3Jldm1hcCgpIGNhbiBub3cg
YWxzbyB0b3VjaCBhIGZyZWVkIHJldm1hcCBlbnRyeS4gSXQgbWlnaHQKPm1ha2Ugc2Vuc2UgdG8g
Zml4IHRoZSBJUEkgaXNzdWUgZmlyc3QgKG1heWJlIHVzaW5nIHdhaXQ9MSwgdGhvdWdoIHRoYXQK
Pm5lZWRzIHRvIGJlIGNoZWNrZWQpIGFuZCBwdXQgaXQgYmVmb3JlIHRoaXMgcGF0Y2guCj4KPlBs
ZWFzZSBjb25zaWRlciBpZiB3ZSBjYW4gZml4IGl0IGZpcnN0IChtYXliZSB1c2luZyB3YWl0PTEs
IG5lZWQgdG8KPmNoZWNrKSBhcyBwYXRjaCAxLzIgd2l0aCB0aGlzIHBhdGNoIGFzIDIvMi4KPgoK
VGhhbmtzIGZvciBwb2ludGluZyB0aGlzIG91dC4gSSdsbCB0YWtlIGEgbG9vay4KCkJlc3QgUmVn
YXJkcywKSGFveGlhbmcgTGkKCg==

