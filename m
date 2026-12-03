Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE8B606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 03:24:56 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg0P30Kdhz3cjQ;
	Thu, 03 Dec 2026 14:24:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796268295;
	cv=none; b=Y51g+8g2ksNDpqZEyiUntgQPmr3LYheRuXhcsWtvVLsHqrTMjcWjywKLAYsVVq4Z5GjVPbJ1aa/CAn+dkQnyQQNtg1+53IgqQDfVQ5qNNKDu6SYO6ekUIVbqD+jPa8VbdSVN86a1a1J8c4A8uEl3EFJOXi50v5jiUCGL8x9cj6IQyGOiJzOLX/zIIxTZrf87t/cT36DAqZ/t9RPH3YvPVE5se4HfxDt7wLWw0WdHwZ/Bs0K2CF4ZRhaRqDqs2WjCTrf7NASO5PHtRa2lR2fR0k7+RNmDKnyDMtS6w1PxyFFoYVMMPQYpBCyKRvJVEGlizAn6AwSkzazwH5snw+w3Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796268295; c=relaxed/relaxed;
	bh=W4NbOkBAyIl8GyK3X5OLeRcv41WlqIvMpk2rQeHg/es=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=nbMKvvprJopGXo3ypvVcwimI332xhdo/cToB9ThXGF5EDgEvTZwxUe55xFjV4xaNOLZxW4oSAGcQVBVftrEfFNPLPDLfMxqaskRfM6bOpDSwenxSbyu6i9gZ2J+CRj0KFhKkGbLfIm95ePebSGDNGHP58WL+eo7FIOZjQldb5Lwdg2lKZb1+lwDePKMPyOVt2EAQ1DVNXYcEnrR4qMx1GoK/xabC87q9rkKNPPS4Ug+3NGQBcmzfnYhMN9ym8WyHl+Bczl3RSWaDZpi99eTV2EK6lZj85BSdKCX9NWefvXrh6bIeILw3wKNa+doKmbzx8hflSW8WMlHxmRnvNjjPlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn; spf=pass (client-ip=159.226.251.81; helo=cstnet.cn; envelope-from=pengpeng@iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=iscas.ac.cn (client-ip=159.226.251.81; helo=cstnet.cn; envelope-from=pengpeng@iscas.ac.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 398 seconds by postgrey-1.37 at boromir; Thu, 03 Dec 2026 14:24:53 AEDT
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg0P16b0Mz3cj9
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 14:24:53 +1100 (AEDT)
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn75Bu3xBrFGRFAg--.30514S2;
	Thu, 03 Dec 2026 11:18:06 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: nayna <nayna@imap.linux.ibm.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	kees@kernel.org,
	srikar@linux.ibm.com,
	nathanl@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/pseries/lparcfg: size the scratch buffer to the system parameter payload
Date: Thu,  3 Dec 2026 11:18:04 +0800
Message-ID: <20261203031804.50277-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <5f37b3e3b411b8711793b637561326e2@imap.linux.ibm.com>
References: <20260401160316.88551-1-pengpeng@iscas.ac.cn> <5f37b3e3b411b8711793b637561326e2@imap.linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADn75Bu3xBrFGRFAg--.30514S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbKsjUUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nayna,

This was a static finding, not a crash or a particular firmware
payload. I don't have an example of a shipping system returning a
single token that long.

The size of the reply does bound any one token, but it does not
show that the token fits the smaller scratch buffer. In
parse_system_parameter_string(), w_idx advances until a delimiter. Is
there a PAPR limit on an individual vendor-defined token that the
parser can rely on? I would distinguish that from the maximum size of
the get-system-parameter buffer in the change description.

Thanks,
Pengpeng


