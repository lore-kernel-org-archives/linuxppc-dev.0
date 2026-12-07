Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BBF606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 18:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C2wI1ZCS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjrqz61tkz2yNj;
	Tue, 08 Dec 2026 05:54:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669679;
	cv=none; b=TOvK8hqDmdEVJazFwFelFmde2ggZsbaxyeQKIDhg0XRYyeti7PxUrtZt+rIU4tMtOjXkzeTHMlSsCAg88SEkJyiOLUBt9ua2p2nuPfskqdqj1XxVViDKiHxJBCyO/Y1Qq5zv7/Cu0Ga7R7jx8+1nwJ/XG2BofXgDsp7lnSVmwKZ8z2AyOpbpRpVU0QKKWZvf5u2oCO6dM5X9Jhr5+o8Sb/pk3vrB1t+la/1PGFMG5kipkv5rdki+klC0nB7+66eTe00CLDptVGYtJCHdpeXidDokm7vOpNVExdGSP+DUJjI9sbX6/cUGYUcF9IbUy1iS1r7v7i8dATqap9syVp/vAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669679; c=relaxed/relaxed;
	bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
	h=Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 References:In-Reply-To; b=omhh/RpXo/eZijPtaLXzpiaDqcZPkBEKSGjO3tUz6n9i7JpOCnLMEMYDU7/wpm/yA5q5AT/pg3Yd1BsZaqJmEsnJgu0JHbgdH3pJaLhdkd6JDryOmGZyzstWemJnNqifcyCsRmSVo7SoaVLkfdoccXXOywJi7gV9IdeIPFPA8KJOF+VeNzA3UKyt/FllXeasZ3QgKLHrW6GqLJ+yFetmGDwQJWp6oIjvRUvJ/fG64l+slvWi3dFo7BHZ4UEDMX51FVhDNy3nO97ea2LT6fl/XqJc0oW41Un05mbmVn5UJzF5Ou4a34pR70P4/I0L4LyArA2WuZOeXCeSavw2DbpsUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C2wI1ZCS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C2wI1ZCS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrqy59hjz2xSS
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 05:54:38 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1553642b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 10:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796669676; x=1797274476; darn=lists.ozlabs.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=C2wI1ZCSFi+9CKfNtQUaOUsL70iutnfOk/jbOK4giDAZQvltVrhvU9MliRIRrRR/DU
         m9H4vmXCZEpQN1qeObc7uARhyHoKtKrnpsmgcUuOdqoadqB1PQMZn5p7sJMeL0JrXe1Y
         W6JzgsSaR4uqYqQMAUyg+n29fhKt/fFB36HsVmKbSlNphb5rhgemRBoRq+eJ8LsKcjlU
         z1kfBtcvxlMEOVHyMEjcUcAxQf6rGXjrI3ufV7lTSfHrYpRxqQfP76aWaJzhfde8ucBU
         YtOlcGytSr27ryZwgReibjJmWBHRMQm/RIpEmJohGVJVf+mV6NwhzN+um1/Kd+8fsAMr
         Vs3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669676; x=1797274476;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=athMYK49a9s5k+aqf+mBYVXuAqf+5bKFB+SY9EF9H+mn+00/IqDc0hHtL0KIORWEzK
         +P6eXivoJUN5xKSQ8/JrvuOaFoB2ubxew6e4Vvk7Ornk4d7Ea7bjHDlmU6+DaJ4HvZb0
         6z4rr+fjjB0e5JQBZW9tU8QHD7FNQYcjp/oeQISPZoKbxmCnOEuuC/juN87JaYobHu2L
         n/fEmlsPphUgwY7V3E6WLqSmXOLGvZExtfdR+ZY46b4NyO1IxmjuqZgBHVkgEC2k+1Qa
         Z0n5BIzkqlkx0LR8H/iWHWm9pssDYg6NKLc98phcjGXgfHakhXEgG+wdYTp17KRv/dgj
         lTLw==
X-Forwarded-Encrypted: i=1; AL+hErE6+KfpldgqLD5s0d6LBbhl2rSNgYCM84e/bkFYLZ9sVIe8U9xYfFh1/LDkwOhTs9tP5TN5iiHzwtgivFc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8lHHprC/oopBPT0SZKJ5rF8EX5oc3t1Zv6DpP3ckDa3JQOfule
	1VO0G/pMmv4ZKelRHiwIIg+dIL8dGJJDihaz9LxpCx3wGHA3dLw7VIy3o3nIRy4g78q539qmY6J
	vsf8dXQ==
X-Gm-Gg: AZFdTZfEQT5HswrL4DaRlqvNSqV2CAuJ0r4B7/dYd90upNJHDgMmOKSAhOcf2ORjUkL
	NOjkgJ7MCkWKD99cLlJDBo4j0c8bvTCyOXEEWwJr2qy84ssA41hvbsq7+HGQSzpp8m7EtVgtyNg
	RjNGJlHeN9Q/1CJ5KFKVF0FSL1+pbb9ZlTEU9FriYpjMjoU1JAS45AXxsLP3wpjOTlbB1e4X/De
	4LYsJ7Ex28SXmSKCiCJS2P4k0DwqFGWpzPbnPhvJ+yC0ZOiuG7m1cUV+uH4SPoNMN8mXBcB/1Iz
	j3xbBFuxdfHjHU8mBZOKDMu2H27V9Sb6uQa0smbh4xP3fV0NcXy3Ycj3XDSDq/PBxk1aocZkBgW
	LO8BM7WjT8nClPnWvoeuC9GwjWfl2HtHjNyDacZRmrLwXTQXqmULBW0GPajskVGyHZlAJTgVsKz
	sumJcKy66wYhrTykMICUhb6Ho7Wa/DD7TvlS+MVZuc/IA6C+yFCrj0KqOecl72F8hZuZJQajXZw
	dFN1PbTfH6Wmwuc5L66/4Ti+XBzYY5LJ0HPYmgXSsZrc1HkoP4xOH+DnTFinsvS9zhIB8GECmUQ
	cq6XebhVGuob/d7/GSGplHreLw5h49NXWO91hR+bngOOEsAbagvWLNYRX7N5UmbU
X-Received: by 2002:a05:6a00:a213:b0:881:158b:ea8c with SMTP id d2e1a72fcca58-8de2d915297mr10046361b3a.26.1796669675252;
        Mon, 07 Dec 2026 10:54:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm6478790b3a.31.2026.12.07.10.54.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:54:34 -0800 (PST)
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
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:54:33 -0800
Message-Id: <DNEQ8TOH2D0W.BLLHFV01LIKM@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com> <axSAst7RrbhjpzKg@wunner.de>
In-Reply-To: <axSAst7RrbhjpzKg@wunner.de>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 1:22 PM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
>> +static void pci_reserve_pcie_state(struct pci_dev *dev)
>> +{
>> +	unsigned int i;
>> +	int rc;
>> +
>> +	if (!pci_is_pcie(dev))
>> +		return;
>> +
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		unsigned int off =3D dev->pcie_cap + pcie_saved_regs[i];
>> +
>> +		rc =3D pci_reserve_saved_cap(dev, off, sizeof(u16));
>> +		if (rc) {
>> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
>> +				ERR_PTR(rc));
>> +			return;
>> +		}
>> +	}
>>  }
>
> The code comment in pci_reserve_saved_cap() says that in the
> "off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
> "silently", but here it fails with an error message?
>
> The other two error cases in pci_reserve_saved_cap() are both
> caused by programming errors which result in a WARN splat.
> An additional error message probably doesn't add much value.
>
> So maybe get rid of the error message?

I'll drop the error messages from all of the per-capability reserve
helpers.

The comment was meant to say that the store fails quietly and leaves
reporting to the caller, but a capability name doesn't add much. In v3
the store will print a single warning itself, with the offending offset,
the first time a device describes a register past the end of its config
space. And with the bitmap allocated in v3, an allocation failure will
be reported once during device setup rather than by every capability.

>> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_de=
v *dev)
>>  	 */
>>  	pci_bridge_reconfigure_ltr(dev);
>> =20
>> -	cap =3D (u16 *)&save_state->cap.data[0];
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		u16 reg =3D pcie_saved_regs[i];
>> +		u16 val;
>> +
>> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
>> +			pcie_capability_write_word(dev, reg, val);
>> +	}
>>  }
>
> The API would be more fun to use if the return value wouldn't have
> to be checked, e.g. if the following was possible:
>
> 	pcie_capability_write_word(dev, reg,
> 				   pci_read_saved_cap_word(dev,
> 							   dev->pcie_cap + reg);
>
> Or alternatively:
>
> 	val =3D pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
> 	pcie_capability_write_word(dev, reg, val);
>
> Naively, one would assume that the purpose of the if-condition is to
> check whether the word has actually been saved before.  But that's
> not what the if-condition does.  It once again checks for programming
> errors or a nonsensical location of the PCIe Capability.  Perhaps
> it's okay to just return 0 in that case and emit a WARN splat
> (or fail silently for the nonsensical location).

The if-condition also covers the case where the store couldn't be
allocated, where returning 0 would mean writing zeros to Device Control,
Link Control, etc. on restore. But that's better handled once per
function than once per register.

So in v3 the get accessors will return the value, and the few callers
that write a saved value back (PCIe, L1SS, VC and the Device Control
update in pcie_set_mps()) will check a new pci_saved_config_available()
once up front. Trying to get a value that was never reserved, or getting
one when the store isn't available, will WARN since both indicate a
kernel bug.

Eventually I'd like to fail creating the pci_dev if allocating the
saved state fails, at which point pci_saved_config_available() can go
away too.

>> +++ b/drivers/pci/quirks.c
>> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev=
 *pdev)
>>  		ret =3D pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>>  		if ((ret !=3D PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>>  			pdev->cfg_size =3D PCI_CFG_SPACE_SIZE;
>> -
>> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
>> -			return;
>> -
>> -		/* Save PCIe cap */
>> -		state =3D kzalloc(sizeof(*state) + size, GFP_KERNEL);
>> -		if (!state)
>> -			return;
>> -
>> -		state->cap.cap_nr =3D PCI_CAP_ID_EXP;
>> -		state->cap.cap_extended =3D 0;
>> -		state->cap.size =3D size;
>> -		cap =3D (u16 *)&state->cap.data[0];
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
>> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>>  	}
>>  }
>
> Took me a while to understand why these lines are no longer needed
> (the explanation is buried in the commit message) but this is a neat
> simplification.  Same for the ASPM changes.

Thanks. I'll move the explanation into its own paragraph near the top of
the commit message in v3, here and in the ASPM patches.

